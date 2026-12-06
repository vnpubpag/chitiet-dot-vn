<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_02TK_SDDPNN_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:77%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:23% ; vertical-align: top;" rowSpan="5" align="top">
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
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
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
			<!-- <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div> -->
			<div><b>1. Người nộp thuế </b></div>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="2">	<b>[04a]</b> Mã phi nông nghiệp: <xsl:value-of select="$tkchinh/NguoiNopThue/ct04a"/></td>
				</tr>
				<tr>
					<td colspan="2">	<b>[04]</b> Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></td>
				</tr>
				<tr>
					<td colspan="2"> <b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td>
				</tr>
				<tr>
					<td colspan="2"> <b>[06]</b> Địa chỉ trụ sở: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>	</td>
				</tr>
				<tr>
					<td><b>[06.1]</b> Số nhà: <xsl:value-of select="$tkchinh/NguoiNopThue/ct06_1"/></td>
					<td><b>[06.2]</b> Đường/phố: <xsl:value-of select="$tkchinh/NguoiNopThue/ct06_2"/></td>
				</tr>
				<tr>
					<td><b>[06.3]</b> Tổ/thôn: <xsl:value-of select="$tkchinh/NguoiNopThue/ct06_3"/></td>
					<td><b>[06.4]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$ttkthue/NNT/phuongXa"/>	</td>
				</tr>
				<tr>
					<td><b>[06.5]</b>  Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>					</td>
				</tr>
				<tr>
					<td><b>2. Tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có)</b></td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="2"><b>[07]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế: 	</td>
					</tr>
					<tr>
						<td colspan="2"><b>[08]</b> Mã số thuế: 	</td>
					</tr>
					<tr>
						<td><b>[09]</b>  Hợp đồng dịch vụ làm thủ tục về thuế: Số                          </td>
						<td> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="2">
							<b>[07]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): 
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[08]</b> Mã số thuế: 
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[09]</b>  Hợp đồng dịch vụ làm thủ tục về thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
			</table>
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_02TK_SDDPNN_TT89">
		<xsl:with-param name="mauTKhai" select="'02/TK-SDDPNN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
            <div><b>3. Thửa đất chịu thuế</b></div>
			<div><b>[10]</b> Thông tin người sử dụng đất:</div>
				<table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Tên tổ chức/cá nhân</b></td>
							<td class="align-c"><b>Mã số thuế</b></td>
							<td class="align-c"><b>Số định danh cá nhân/Số hộ chiếu</b></td>
							<td class="align-c"><b>Tỷ lệ</b></td>
						</tr>
						<xsl:for-each select="$tkchinh/ThuaDatChiuThue/NguoiSuDungDat/CTietNguoiSuDungDat">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="tenToChuc_caNhan"/></td>
								<td class="align-c"><xsl:value-of select="mst"/></td>
								<td class="align-c"><xsl:value-of select="cmnd_cccd_hoChieu"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:formatNumber(tyLe)"/></td>
								<!-- <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td> -->
	         				</tr>	
	         		</xsl:for-each>	
					</table>
					<tr>
					     <td><b>[11]</b>  Nguồn gốc thửa đất: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/NguonGocThuaDat/tenNguonGoc"/> </td>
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
							<xsl:when test="$tkchinh/ThuaDatChiuThue/NguonGocThuaDat/NguonGocChuyenGiao">
								<xsl:for-each select="$tkchinh/ThuaDatChiuThue/NguonGocThuaDat/NguonGocChuyenGiao">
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
				<table class="ttinnnt_table">
					<tr>
					     <td colspan="2"> <b>[12]</b> Địa chỉ thửa đất:</td>
				    </tr>					
				    <tr>
					     <td><b>[12.1]</b>  Số nhà: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/DiaChiThuaDat/ct12_1"/> </td>
					     <td><b>[12.2]</b>  Đường/phố: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/DiaChiThuaDat/ct12_2"/> </td>
				    </tr>	
				    <tr>
					     <td><b>[12.3]</b>  Tổ/thôn: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/DiaChiThuaDat/ct12_3_ten"/> </td>
					     <td><b>[12.4]</b>  Xã/phường/đặc khu: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/DiaChiThuaDat/ct12_4_ten"/> </td>
				    </tr>
<tr>
					     <td><b>[12.5]</b>  Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/DiaChiThuaDat/ct12_5_ten"/> </td>
				    </tr>
<tr>
					     <td colspan="2"> <b>[13]</b> Đã có giấy chứng nhận: [<xsl:if test="$tkchinh/ThuaDatChiuThue/GiayChungNhan/ct13='true'">x</xsl:if>]</td>
				    </tr>	
				    <tr>
					     <td><b>[13.1]</b>  Số giấy chứng nhận: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/GiayChungNhan/ct13_1"/> </td>
					     <td><b>[13.2]</b>  Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ThuaDatChiuThue/GiayChungNhan/ct13_2,'dd/mm/yyyy')"/> </td>
				    </tr>	
				    <tr>
					     <td><b>[13.3]</b>  Thửa đất số: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/GiayChungNhan/ct13_3"/> </td>
					     <td><b>[13.4]</b>  Tờ bản đồ số: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/GiayChungNhan/ct13_4"/> </td>
				    </tr>
<tr>
					     <td><b>[13.5]</b>  Diện tích: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/GiayChungNhan/ct13_5"/> </td>
					     <td><b>[13.6]</b>  Loại đất/ Mục đích sử dụng: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/GiayChungNhan/ct13_6_ten"/> </td>
				    </tr>	
<tr>
					    <td colspan="2"> <b>[14]</b> Thời điểm bắt đầu sử dụng đất: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ThuaDatChiuThue/ct14,'dd/mm/yyyy')"/> </td>
				    </tr>
<tr>
					     <td colspan="2"> <b>[15]</b> Thời điểm thay đổi thông tin của thửa đất: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ThuaDatChiuThue/ct15,'dd/mm/yyyy')"/> </td>
				    </tr>
					<tr>
					     <td colspan="2"> <b>4. Đối tượng miễn, giảm thuế [16]</b></td>
				    </tr>					
				    <tr>
						 <td colspan="2"><b>[16.1]</b>Trường hợp miễn, giảm  <i> (ghi rõ trường hợp thuộc diện được miễn, giảm thuế)</i>: <xsl:value-of select="$tkchinh/DoiTuongMienGiam/ct16_ten"/> </td>
				    </tr>
					<tr>
						 <td colspan="2"><b>[16.2]</b>Kỳ tính thuế/ Khoảng thời gian đề nghị miễn, giảm:</td>
				    </tr>
					<tr>
						 <td>Từ kỳ: <xsl:value-of select="$tkchinh/DoiTuongMienGiam/kytinhthue/tuKy"/> </td>
						 <td>Đến kỳ: <xsl:value-of select="$tkchinh/DoiTuongMienGiam/kytinhthue/denKy"/> </td>
				    </tr>
				</table>
			<div><b>5. Căn cứ tính thuế: </b></div>
			<table>
					<tr>
					     <td> <b>[17]</b> Diện tích đất thực tế sử dụng: <xsl:value-of select="ihtkk:formatNumber($tkchinh/CanCuTinhThue/ct17)"/> </td>
				    </tr>	
				    <tr>
					     <td> <b>[18]</b> Thông tin xác định giá đất:</td>
				    </tr>	
				    <tr>
					     <td> <b>[18.1]</b> Loại đất:  <xsl:value-of select="$tkchinh/CanCuTinhThue/CT18/ct18_1_ten"/> </td>
				    </tr>	
				    <tr>
					     <td> <b>[18.2]</b> Tên đường/vùng: <xsl:value-of select="$tkchinh/CanCuTinhThue/CT18/ct18_2_ten"/> </td>
				    </tr>	
				    <tr>
					     <td colspan="3"> <b>[18.3] </b>Đoạn đường/khu vực: <xsl:value-of select="$tkchinh/CanCuTinhThue/CT18/ct18_3_ten"/> </td>
				    </tr>	
				    <tr>
					     <td> <b>[18.4]</b> Loại đường: <xsl:value-of select="$tkchinh/CanCuTinhThue/CT18/ct18_4_ten"/> </td>
					     <td> <b>[18.5]</b> Vị trí/hạng: <xsl:value-of select="$tkchinh/CanCuTinhThue/CT17/ct18_5_ten"/> </td>
				    </tr>	
				    <tr>
					     <td> <b>[18.6]</b> Giá đất: <xsl:value-of select="ihtkk:formatNumber($tkchinh/CanCuTinhThue/CT18/ct18_6)"/> </td>
					     <td> <b>[18.7]</b> Hệ số (đường/hẻm): <xsl:value-of select="$tkchinh/CanCuTinhThue/CT18/ct18_7"/> </td>
				    </tr>	
				    <tr>
					     <td> <b>[18.8]</b> Giá 1 m2 đất <i>(Giá đất theo mục đích sử dụng): </i> <xsl:value-of select="ihtkk:formatNumber($tkchinh/CanCuTinhThue/CT18/ct18_8)"/> </td>
				    </tr>
<tr>
					     <td> <b>[18.9]</b> Bảng kê nhiều vị trí: <xsl:if test="$tkchinh/CanCuTinhThue/CT18/ct18_9='true'">[x]</xsl:if> </td>
				    </tr>					
			</table>
			<div><b>6. Tính thuế </b></div>
			<div><b>6.1 </b> Đất ở <i>(Tính cho đất ở, bao gồm cả trường hợp sử dụng đất ở để kinh doanh)</i></div>
			<div>Tính trên diện tích có quyền sử dụng</div>
			<table class="ttinnnt_table">
					<tr>
					     <td colspan="2"> <b>[19]</b> Diện tích: <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_1/ct19)"/> </td>
					     <td> <b>[20]</b> Số thuế phải nộp (<b>[20] = [19]*[18.8]*</b><i>0,03%</i>): <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_1/ct20)"/> </td>
				    </tr>	
				    <!-- <tr>
					     <td data-ix-endtag="1"/>
					     <td> <i>[22]=[21]*[20.8]*0,03%</i></td>
				    </tr> -->	
			</table>
			<div><b>6.2 </b> Đất ở nhà nhiều tầng, có nhiều hộ ở - Tính trên diện tích sàn có quyền sử dụng  </div>
			<table class="ttinnnt_table">
					<tr>
					     <td colspan="2"> <b>[21]</b> Diện tích: <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_2/ct21)"/> </td>
					     <td> <b>[22]</b> Hệ số phân bổ: <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_2/ct22)"/> </td>
				    </tr>
					<tr>
					     <td colspan="3"> <b>[23]</b> Số thuế phải nộp (<b>[23]=[21]*[22]*[18.8]*</b><i>0,03%</i>): <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_2/ct23)"/> </td>
				    </tr>
				    <!-- <tr>
					     <td data-ix-endtag="1"/>
					     <td data-ix-endtag="1"/>
					     <td> <i>[25]=[23]*[24]*[20.8]*0,03% </i></td>
				    </tr>	 -->
			</table>
			<div><b>6.3 </b> Đất sản xuất kinh doanh – Tính trên diện tích sử dụng đúng mục đích:  </div>
			
					<tr>
					     <td colspan="2"><b>[24]</b> Diện tích: <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_3/ct24)"/> </td>
					     <td><b>[25]</b> Hệ số phân bổ <i>(đối với nhà nhiều tầng nhiều hộ ở, nhà chung cư): </i><xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_3/ct25)"/> <i> (Khi không điền hoặc để bằng 0, hệ số sẽ được tính bằng 1).</i> </td>
				    </tr>
			<br/>
			<tr>
					     <td><b>[26]</b> Số thuế phải nộp (<b>[26] = [24]*[25]*[18.8]*</b><i>0,03%</i>): <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_3/ct26)"/> </td>
				    </tr>
			<div><b>6.4 </b> Đất sử dụng không đúng mục đích:  </div>
			<table class="ttinnnt_table">
					<tr>
					     <td colspan="3"><b>[27]</b> Mục đích đang sử dụng: <xsl:value-of select="$tkchinh/TinhThue/CT6_4/ct27_ten"/> </td>
				    </tr>
<tr>
					    <td colspan="3"><b>[28]</b> Hệ số phân bổ  <i>(đối với nhà nhiều tầng nhiều hộ ở, nhà chung cư): </i><xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_4/ct28)"/> <i> (Khi không điền hoặc để bằng 0, hệ số sẽ được tính bằng 1)</i></td>
				    </tr>		
				    <tr>
					     <td colspan="2"><b>[29]</b> Diện tích: <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_4/ct29)"/> </td>
					     <td><b>[30]</b> Giá 1m2 đất: <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_4/ct30)"/> </td>
				    </tr>	
				    <tr>
					     <td colspan="3"><b>[31]</b> Số thuế phải nộp (<b>[31]=[29]*[30]*[28]*</b><i>0,15%</i>): <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_4/ct31)"/> </td>
				    </tr>	
			</table>
			<div><b>6.5 </b> Đất chưa sử dụng theo đúng quy định:  </div>
			<table class="ttinnnt_table">		
				    <tr>
					     <td colspan="3"><b>[32]</b> Diện tích: <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_5/ct32)"/> </td>
				    </tr>	
				    <tr>
					     <td colspan="3"><b>[33]</b> Số thuế phải nộp (<b>[33]=[32]*[18.8]*</b><i>0,15%</i>): <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_5/ct33)"/> </td>
				    </tr>	
			</table>
			<div><b>6.6 </b> Đất lấn, chiếm: </div>
			<table class="ttinnnt_table">
					<tr>
					     <td colspan="3"><b>[34]</b> Mục đích đang sử dụng: <xsl:value-of select="$tkchinh/TinhThue/CT6_6/ct34_ten"/> </td>
				    </tr>
<tr>
					    <td colspan="3"><b>[35]</b> Hệ số phân bổ  <i>(đối với nhà nhiều tầng nhiều hộ ở, nhà chung cư): </i><xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_6/ct35)"/> <i> (Khi không điền hoặc để bằng 0, hệ số sẽ được tính bằng 1)</i></td>
				    </tr>
				    <tr>
					     <td colspan="2"><b>[36]</b> Diện tích: <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_6/ct36)"/> </td>
					     <td><b>[37]</b> Giá 1m2 đất: <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_6/ct37)"/> </td>
				    </tr>	
				    <tr>
					     <td colspan="3"><b>[38]</b> Số thuế phải nộp (<b>[38]=[36]*[37]*[35]*</b><i>0,2%</i>): <xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/CT6_6/ct38)"/> </td>
				    </tr>	
			</table>
			<div><b>7. [39] Tổng số thuế phải nộp trước miễn giảm ([39]=[20]+[23]+[26]+[31]+[33]+[38]): </b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoThuePhaiNopTruocMG/ct39)"/></div>
			<div><b>8. [40] Số thuế được miễn, giảm: </b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoThueMienGiam/ct40)"/> </div>
			<div><b>9. [41] Tổng số thuế phải nộp  <i>([41]=[39]-[40]): </i></b> <xsl:value-of select="ihtkk:formatNumber($tkchinh/SoThuePhaiNop/ct41)"/></div>
			<div><b>10. [42] Nộp cho cả thời kỳ ổn định  </b>(trong chu kỳ ổn định 5 năm) <i>[42] ([42]=[41]* (5 hoặc số năm còn lại của chu kỳ ổn định): </i> <xsl:value-of select="ihtkk:formatNumber($tkchinh/NopCaThoiKyOnDinh/ct42)"/></div>
				
<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter_TT89"/>
	<br/>
<div id="sigDiv"/>
</td>
</tr>
</table>	
	</div>
		</div>
		
		
	</xsl:template>		
</xsl:stylesheet>