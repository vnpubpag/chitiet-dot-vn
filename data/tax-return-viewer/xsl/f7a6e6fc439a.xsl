<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
		<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_04_TK_SDDPNN">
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
		<xsl:template name="tkhaiFooter_04_TK_SDDPNN">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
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
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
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
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính)'"/>
		 <xsl:call-template name="tkhaiHeader_04_TK_SDDPNN">
		<xsl:with-param name="mauTKhai" select="'04/TK_SDDPNN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<div class="align-l">
				   <p><b>I. PHẦN NGƯỜI NỘP THUẾ TỰ KHAI</b></p>
				   <p><b>1. Người nộp thuế:</b></p>
				   <p><b>[04]</b> Họ và tên: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></p>
				   <p><b>[05]</b> Ngày/tháng/năm sinh: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinNNT/ngaySinh,'dd/mm/yyyy')"/></p>
				   <p><b>[06]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></p>
				   <p><b>[07]</b> Số định danh cá nhân (trường hợp cá nhân chưa có MST: <xsl:value-of select="$tkchinh/TTinNNT/soDinhDanh"/></p>
				   <p><b>[08]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinNNT/ngayCap,'dd/mm/yyyy')"/>. <b>[08]</b> Nơi cấp: <xsl:value-of select="$tkchinh/TTinNNT/noiCap"/></p>
				   <p><b>[10]</b> Địa chỉ cư trú:</p>
				   <p>     <b>[10.1]</b> Số nhà: <xsl:value-of select="$tkchinh/TTinNNT/soNha"/>. <b>[10.2]</b> Đường/phố: <xsl:value-of select="$tkchinh/TTinNNT/duongPho"/></p>
				   <p>     <b>[10.3]</b> Tổ/thôn: <xsl:value-of select="$tkchinh/TTinNNT/toThon"/>. <b>[10.4]</b> Xã/phường/đặc khu: <xsl:value-of select="$ttkthue/NNT/phuongXa"/></p>
				   <p>     <b>[10.5]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></p>
				   <p><b>[11]</b> Địa chỉ nhận thông báo thuế: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/></p>
				   <p><b>[12]</b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/></p>
				   
				   <p><b>2. Đại lý thuế (nếu có):</b></p>
				   <p><b>[13]</b> Tên đại lý thuế</p>
				   <p><b>[14]</b> Mã số thuế: </p>
				   <p><b>[15]</b> Hợp đồng đại lý thuế: Số:          Ngày:</p>
				   
				   <p><b>3. Thửa đất chịu thuế:</b></p>
				   <p><b>[16]</b> Thông tin người sử dụng đất:</p>
				   <table class="tkhai_table" border="1">
						<tr class="align-c">
							<th width="8%">
								STT
							</th>		
							<th width="23%">
								Họ và tên
							</th>
							<th width="23%">
								MST
							</th>
							<th width="23%">
								Số định danh cá nhân
							</th>
							<th width="23%">
								Tỷ lệ
							</th>
						</tr>
						<xsl:for-each select="$tkchinh/TTinThuaDat/NguoiSuDungDat">
							<tr>
								<td class="align-c">
									<xsl:if test="stt !=''">
										<xsl:value-of select="stt"/>
									</xsl:if>
								</td>										
								<td class="align-l">
									<xsl:if test="hoTen !=''">
										<xsl:value-of select="hoTen"/>
									</xsl:if>
								</td>
								<td class="align-c">
									<xsl:if test="mst !=''">
										<xsl:value-of select="mst"/>
									</xsl:if>
								</td>
								<td class="align-l">
									<xsl:if test="soDinhDanh !=''">
										<xsl:value-of select="soDinhDanh"/>
									</xsl:if>
								</td>
								<td class="align-l">
									<xsl:if test="tyLe !=''">
										<xsl:value-of select="tyLe"/>
									</xsl:if>
								</td>
							</tr>
						</xsl:for-each>
				   </table>
				   <p><b>[17]</b> Địa chỉ thửa đất:</p>
				   <p>     <b>[17.1]</b> Số nhà: <xsl:value-of select="$tkchinh/TTinThuaDat/DiaChiThuaDat/soNha"/>. <b>[17.2]</b> Đường/phố: <xsl:value-of select="$tkchinh/TTinThuaDat/DiaChiThuaDat/duongPho"/></p>
				   <p>     <b>[17.3]</b> Tổ/thôn: <xsl:value-of select="$tkchinh/TTinThuaDat/DiaChiThuaDat/toThon"/>. <b>[17.4]</b> Xã/phường/đặc khu: <xsl:value-of select="$tkchinh/TTinThuaDat/DiaChiThuaDat/phuongXa"/></p>
				   <p>     <b>[17.5]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/TTinThuaDat/DiaChiThuaDat/tenTinhNNT"/></p>
				   <p><b>[18]</b> Là thửa đất duy nhất: [<xsl:if test="$tkchinh/TTinThuaDat/thuaDat_duyNhat = 'true' or $tkchinh/TTinThuaDat/thuaDat_duyNhat= '1'">x</xsl:if>]</p>
				   <p><b>[19]</b> Đăng ký kê khai tổng hợp tại (Xã/phường/đặc khu): <xsl:value-of select="$tkchinh/TTinThuaDat/KeKhaiTai/tenPhuong"/></p>
				   <p><b>[20]</b> Đã có giấy chứng nhận: [<xsl:if test="$tkchinh/TTinThuaDat/CoGiayCNhan/giayCNhan = 'true' or $tkchinh/TTinThuaDat/CoGiayCNhan/giayCNhan= '1'">x</xsl:if>]</p>
				    <p>     <b>[20.1]</b> Số giấy chứng nhận: <xsl:value-of select="$tkchinh/TTinThuaDat/CoGiayCNhan/soGiay"/>. <b>[20.2]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinThuaDat/CoGiayCNhan/ngayCap,'dd/mm/yyyy')"/></p>
				   <p>     <b>[20.3]</b> Thửa đất số: <xsl:value-of select="$tkchinh/TTinThuaDat/CoGiayCNhan/soThuaDat"/>. <b>[20.4]</b> Tờ bản đồ số: <xsl:value-of select="$tkchinh/TTinThuaDat/CoGiayCNhan/soToBanDo"/></p>
				   <p>     <b>[20.5]</b> Diện tích: <xsl:value-of select="$tkchinh/TTinThuaDat/CoGiayCNhan/dienTich"/>. <b>[20.6]</b> Loại đất/ Mục đích sử dụng: <xsl:value-of select="$tkchinh/TTinThuaDat/CoGiayCNhan/loaiDat"/></p>
				   <p><b>[21]</b> Tổng diện tích thực tế sử dụng cho mục đích phi nông nghiệp:</p>
				   <p>     <b>[21.1]</b> Diện tích đất sử dụng đúng mục đích: <xsl:value-of select="$tkchinh/TTinThuaDat/DienTichThucTe/dienTichDung"/></p>
				   <p>     <b>[21.2]</b> Diện tích đất sử dụng sai mục đích/chưa sử dụng theo đúng quy định: <xsl:value-of select="$tkchinh/TTinThuaDat/DienTichThucTe/dienTichSai"/></p>
				    <p>     <b>[21.3]</b> Hạn mức (nếu có): <xsl:value-of select="$tkchinh/TTinThuaDat/DienTichThucTe/hanMuc"/></p>
					<p>     <b>[21.4]</b> Diện tích đất lấn, chiếm: <xsl:value-of select="$tkchinh/TTinThuaDat/DienTichThucTe/dienTichChiem"/></p>
					<p><b>[22]</b> Chưa có giấy chứng nhận: [<xsl:if test="$tkchinh/TTinThuaDat/ChuaGiayCNhan/chuaCoGiayCN = 'true' or $tkchinh/TTinThuaDat/ChuaGiayCNhan/chuaCoGiayCN= '1'">x</xsl:if>]</p>
					<p>     <b>[22.1]</b> Diện tích: <xsl:value-of select="$tkchinh/TTinThuaDat/ChuaGiayCNhan/dienTich"/></p>
				    <p>     <b>[22.2]</b> Loại đất/ Mục đích đang sử dụng: <xsl:value-of select="$tkchinh/TTinThuaDat/ChuaGiayCNhan/loaiDat"/></p>
					<p><b>[23]</b>Thời điểm bắt đầu sử dụng đất: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinThuaDat/thoiDiemSD,'dd/mm/yyyy')"/></p>
					<p><b>[23]</b>Thời điểm thay đổi thông tin của thửa đất: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinThuaDat/thoiDiemTD,'dd/mm/yyyy')"/></p>
					<p><b>4. Đối với đất ở nhà nhiều tầng nhiều hộ ở, nhà chung cư [25]</b></p>
					<p>     <b>[25.1]</b> Loại nhà: <xsl:value-of select="$tkchinh/NhaChungCu/loaiNha"/>. <b>[25.2]</b> Diện tích: <xsl:value-of select="$tkchinh/NhaChungCu/dienTich"/>. <b>[25.3]</b> Hệ số phân bổ: <xsl:value-of select="$tkchinh/NhaChungCu/heSo"/> </p>
					<p><b>5. Trường hợp miễn, giảm thuế [26]</b><i> (ghi rõ trường hợp thuộc diện được miễn, giảm thuế như: thương binh, gia đình thương binh liệt sỹ, đối tượng chính sách, ...)</i>: <xsl:value-of select="$tkchinh/MienGiam/thuocDien"/></p>
			   </div>
		</div>		
      </div>

		<xsl:call-template name="tkhaiFooter_04_TK_SDDPNN">
			<xsl:with-param name="mauTKhai" select="'04/TK_SDDPNN'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		</xsl:call-template>
	</xsl:template>		
</xsl:stylesheet>