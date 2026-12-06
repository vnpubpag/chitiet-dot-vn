<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
		<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_01_TK_SDDPNN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
					</td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: </td>
				</tr>
				<tr>
						<td class="align-c">Năm: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					    </td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<br/>
		</div>
	</xsl:template>
		<xsl:template name="tkhaiFooter_TT89">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/ <br/>Ký điện tử/ Xác nhận điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
		 
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
		 <xsl:call-template name="tkhaiHeader_01_TK_SDDPNN">
		<xsl:with-param name="mauTKhai" select="'01/TK_SDDPNN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<div class="align-l">
				   <p><b>1. Người nộp thuế:</b></p>
				   <p><b>[04]</b> Họ và tên: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></p>
				   <p><b>[05]</b> Ngày/tháng/năm sinh: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinNNT/ngaySinh,'dd/mm/yyyy')"/></p>
				   <p><b>[06]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></p>
				   <p><b>[07]</b> Số định danh cá nhân/Số hộ chiếu: <xsl:value-of select="$tkchinh/TTinNNT/soDinhDanh"/></p>
				   <p><b>[08]</b> Địa chỉ cư trú:</p>
				   <p>     <b>[08.1]</b> Số nhà: <xsl:value-of select="$tkchinh/TTinNNT/diaChiCuTru/soNha"/>. <b>[08.2]</b> Đường/phố: <xsl:value-of select="$tkchinh/TTinNNT/diaChiCuTru/duongPho"/></p>
				   <p>     <b>[08.3]</b> Tổ/thôn: <xsl:value-of select="$tkchinh/TTinNNT/diaChiCuTru/toThon"/>. <b>[08.4]</b> Xã/phường/đặc khu: <xsl:value-of select="$tkchinh/TTinNNT/diaChiCuTru/tenPhuong"/></p>
				   <p>     <b>[08.5]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/TTinNNT/diaChiCuTru/tenTinh"/></p>
				   <p><b>[09]</b> Địa chỉ nhận thông báo thuế: <xsl:value-of select="$tkchinh/TTinNNT/diaChiTBThue/soNha"/></p>
				   <p><b>[10]</b> Điện thoại: <xsl:value-of select="$ttkthue/TTinNNT/dienThoai"/></p>
				   
				   <p><b>2. Tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có):</b></p>
				   <p><b>[11]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế</p>
				   <p><b>[12]</b> Mã số thuế: </p>
				   <p><b>[13]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số:          Ngày:</p>
				   
				   <p><b>3. Thửa đất chịu thuế:</b></p>
				   <p><b>[14]</b> Thông tin người sử dụng đất:</p>
				   
				   <table class="tkhai_table" border="1">	
						 <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Họ và tên</b></td>
							<td class="align-c"><b>Mã số thuế</b></td>						
							<td class="align-c"><b>Số định danh cá nhân/Số hộ chiếu</b></td>	
							<td class="align-c"><b>Tỷ lệ</b></td>							
						</tr>
						
						<xsl:for-each select="$tkchinh/TTinThuaDat/NguoiSuDungDat">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="hoTen"/></td>
								<td class="align-l"><xsl:value-of select="mst"/></td>
								<td class="align-l"><xsl:value-of select="soDinhDanh"/></td>
								<td class="align-l"><xsl:value-of select="tyLe"/></td>								
	         				</tr>
						</xsl:for-each>
				   </table>
				   <tr>
					     <td><b>[15]</b>  Nguồn gốc thửa đất: <xsl:value-of select="$tkchinh/TTinThuaDat/NguonGocThuaDat/tenNguonGoc"/> </td>
				    </tr>
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Tên tổ chức, cá nhân chuyển giao quyền sử dụng đất</b></td>
							<td class="align-c"><b>Mã số thuế</b></td>
							<td class="align-c"><b>Số định danh cá nhân/Số hộ chiếu</b></td>
							<td class="align-c"><b>Mã phi nông nghiệp (nếu có)</b></td>
						</tr>

						<xsl:choose>

							<!-- Có dữ liệu -->
							<xsl:when test="$tkchinh/TTinThuaDat/NguonGocThuaDat/NguonGocChuyenGiao">
								<xsl:for-each select="$tkchinh/TTinThuaDat/NguonGocThuaDat/NguonGocChuyenGiao">
									<xsl:variable name="currentRows" select="position()"/>
									<tr>
										<td class="align-c">
											<xsl:value-of select="$currentRows"/>
										</td>
										<td class="align-l">
											<xsl:value-of select="hoTen"/>
										</td>
										<td class="align-c">
											<xsl:value-of select="mst"/>
										</td>
										<td class="align-c">
											<xsl:value-of select="soDinhDanh"/>
										</td>
										<td class="align-c">
											<xsl:value-of select="maPhiNongNghiep"/>
										</td>
									</tr>
								</xsl:for-each>
							</xsl:when>

							<!-- Không có dữ liệu -->
							<xsl:otherwise>
								<tr>
									<td class="align-c"> </td>
									<td class="align-l"> </td>
									<td class="align-c"> </td>
									<td class="align-c"> </td>
									<td class="align-c"> </td>
								</tr>
							</xsl:otherwise>

						</xsl:choose>
				</table>
				   <p><b>[16]</b> Địa chỉ thửa đất:</p>
				   <p>     <b>[16.1]</b> Số nhà: <xsl:value-of select="$tkchinh/TTinThuaDat/DiaChiThuaDat/soNha"/>. <b>[16.2]</b> Đường/phố: <xsl:value-of select="$tkchinh/TTinThuaDat/DiaChiThuaDat/duongPho"/></p>
				   <p>     <b>[16.3]</b> Tổ/thôn: <xsl:value-of select="$tkchinh/TTinThuaDat/DiaChiThuaDat/toThon"/>. <b>[16.4]</b> Xã/phường/đặc khu: <xsl:value-of select="$tkchinh/TTinThuaDat/DiaChiThuaDat/tenPhuong"/></p>
				   <p>     <b>[16.5]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/TTinThuaDat/DiaChiThuaDat/tenTinh"/></p>
				   <p><b>[17]</b> Là thửa đất duy nhất: [<xsl:if test="$tkchinh/TTinThuaDat/thuaDat_duyNhat = 'true' or $tkchinh/TTinThuaDat/thuaDat_duyNhat= '1'">x</xsl:if>]</p>
				   <p><b>[18]</b> Đăng ký kê khai tổng hợp tại (Xã/phường/đặc khu): <xsl:value-of select="$tkchinh/TTinThuaDat/KeKhaiTai/tenPhuong"/></p>
				   <p><b>[19]</b> Đã có giấy chứng nhận: [<xsl:if test="$tkchinh/TTinThuaDat/CoGiayCNhan/giayCNhan = 'true' or $tkchinh/TTinThuaDat/CoGiayCNhan/giayCNhan= '1'">x</xsl:if>]</p>
				    <p>     <b>[19.1]</b> Số giấy chứng nhận: <xsl:value-of select="$tkchinh/TTinThuaDat/CoGiayCNhan/soGiay"/>. <b>[19.2]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinThuaDat/CoGiayCNhan/ngayCap,'dd/mm/yyyy')"/></p>
				   <p>     <b>[19.3]</b> Thửa đất số: <xsl:value-of select="$tkchinh/TTinThuaDat/CoGiayCNhan/soThuaDat"/>. <b>[19.4]</b> Tờ bản đồ số: <xsl:value-of select="$tkchinh/TTinThuaDat/CoGiayCNhan/soToBanDo"/></p>
				   <p>     <b>[19.5]</b> Diện tích: <xsl:value-of select="$tkchinh/TTinThuaDat/CoGiayCNhan/dienTich"/>. <b>[19.6]</b> Loại đất/ Mục đích sử dụng: <xsl:value-of select="$tkchinh/TTinThuaDat/CoGiayCNhan/loaiDat"/></p>
				   <p><b>[20]</b> Tổng diện tích thực tế sử dụng cho mục đích phi nông nghiệp:</p>
				   <p>     <b>[20.1]</b> Diện tích đất sử dụng đúng mục đích: <xsl:value-of select="$tkchinh/TTinThuaDat/DienTichThucTe/dienTichDung"/></p>
				   <p>     <b>[20.2]</b> Diện tích đất sử dụng không đúng quy định: <xsl:value-of select="$tkchinh/TTinThuaDat/DienTichThucTe/dienTichKhongDung"/></p>
				   <p>     <b>[20.3]</b> Diện tích đất chưa sử dụng theo đúng quy định: <xsl:value-of select="$tkchinh/TTinThuaDat/DienTichThucTe/dienTichChuaSD"/></p>
				    <p>     <b>[20.4]</b> Hạn mức (nếu có): <xsl:value-of select="$tkchinh/TTinThuaDat/DienTichThucTe/hanMuc"/></p>
					<p>     <b>[20.5]</b> Diện tích đất lấn, chiếm: <xsl:value-of select="$tkchinh/TTinThuaDat/DienTichThucTe/dienTichChiem"/></p>
					<p><b>[21]</b> Chưa có giấy chứng nhận: [<xsl:if test="$tkchinh/TTinThuaDat/ChuaGiayCNhan/chuaCoGiayCN = 'true' or $tkchinh/TTinThuaDat/ChuaGiayCNhan/chuaCoGiayCN= '1'">x</xsl:if>]</p>
					<p>     <b>[21.1]</b> Diện tích: <xsl:value-of select="$tkchinh/TTinThuaDat/ChuaGiayCNhan/dienTich"/></p>
				    <p>     <b>[21.2]</b> Loại đất/ Mục đích đang sử dụng: <xsl:value-of select="$tkchinh/TTinThuaDat/ChuaGiayCNhan/loaiDat"/></p>
					<p><b>[22]</b>Thời điểm bắt đầu sử dụng đất: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinThuaDat/thoiDiemSD,'dd/mm/yyyy')"/></p>
					<p><b>[23]</b>Thời điểm thay đổi thông tin của thửa đất: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinThuaDat/thoiDiemTD,'dd/mm/yyyy')"/></p>
					<p><b>4. Đối với đất ở nhà nhiều tầng nhiều hộ ở, nhà chung cư [25]</b></p>
					<p>     <b>[24.1]</b> Loại nhà: <xsl:value-of select="$tkchinh/NhaChungCu/loaiNha"/>. <b>[24.2]</b> Diện tích: <xsl:value-of select="$tkchinh/NhaChungCu/dienTich"/>. <b>[24.3]</b> Hệ số phân bổ: <xsl:value-of select="$tkchinh/NhaChungCu/heSo"/> </p>
                    <table class="ttinnnt_table">
                        <tr>
                            <td colspan="2"> <b>5. Miễn, giảm thuế [25]</b></td>
                        </tr>
                        <tr>
                            <td colspan="2"><b>[25.1]</b>Trường hợp miễn, giảm  <i> (ghi rõ trường hợp thuộc diện được miễn, giảm thuế như: thương binh, gia đình thương binh liệt sỹ, đối tượng chính sách, ...)</i>: <xsl:value-of select="$tkchinh/MienGiam/ten_MG"/> </td>
                        </tr>
                        <tr>
                            <td colspan="2"><b>[25.2]</b>Kỳ tính thuế/ Khoảng thời gian đề nghị miễn, giảm:</td>
                        </tr>
                        <tr>
                            <td>Từ kỳ: <xsl:value-of select="$tkchinh/MienGiam/kytinhthue/tuKy"/> </td>
                            <td>Đến kỳ: <xsl:value-of select="$tkchinh/MienGiam/kytinhthue/denKy"/> </td>
                        </tr>
                    </table>
			   </div>
		</div>		
      </div>

		<xsl:call-template name="tkhaiFooter_TT89">
			<xsl:with-param name="mauTKhai" select="'01/TK_SDDPNN'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		</xsl:call-template>
	</xsl:template>		
</xsl:stylesheet>