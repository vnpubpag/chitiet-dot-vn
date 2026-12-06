<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/>
 <xsl:template name="tkhaiFooter_02LPTB_TT89">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.
</span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ nghiệp vụ chuyên môn về thuế số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ Hoặc TỔ CHỨC, CÁ NHÂN ĐƯỢC  ỦY QUYỀN KHAI THAY</b>
					<br/>
					<i> (Ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử/ Xác nhận điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template> 
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/>
	<xsl:decimal-format name="VN" decimal-separator="," grouping-separator="."/>
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="dacdiemtsan" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/DacDiemTaiSan"/>
		<xsl:variable name="nguongoctsan" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/NguonGocTaiSan"/>
		<xsl:variable name="lydoknop" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/LyDoKhongPhaiNop"/>
		<xsl:variable name="giaytolquan" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/GiayToLienQuan"/>
		<xsl:variable name="CTB1" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/TinhLPhiTruocBa/CTB1"/>
		<xsl:variable name="CTB2" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/TinhLPhiTruocBa/CTB2"/>
		<xsl:variable name="CTB3" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/TinhLPhiTruocBa/CTB3"/>
		<xsl:variable name="CTB4" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/TinhLPhiTruocBa/CTB4"/>
		<xsl:variable name="header" select="$tkchinh/Header"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:variable name="mauTKhai" select="'02/LPTB'"/>
		<link rel="stylesheet" type="text/css" href="/static/css/layout.css"/>
		<link rel="stylesheet" type="text/css" href="/static/css/reset.css"/>
		<div class="main">
	<div class="main_data">
		<div>
		<div style="display: block;">
		<div class="header_div">
			<div align="right" width="900px">
				<div align="center" style="border: 1px solid; width:200px; padding:2px 2px 2px 2px; margin-right:25px;">
					Mẫu số:
					<b>
						<xsl:value-of select="$mauTKhai"/>
					</b>
					<br/>
					<i>
						<xsl:value-of select="$moTaBieuMau"/>
					</i>
				</div>
			</div>
			<table width="100%" cellspacing="0" cellpadding="3">
				<tr>
					<td class="align-c" style="text-align:center;">
						<font class="qhieutkhai">
							<b>
								CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM
								<br/>
								Độc lập-Tự do-Hạnh phúc
							</b>
							<br/>
							-------------------------
						</font>
					</td>
				</tr>
			</table>
			<table id="tblLPTB" width="100%" cellspacing="2" cellpadding="0">
				<tr>
					<td class="align-c" style="text-align:center;" colspan="4">
						<b>TỜ KHAI LỆ PHÍ TRƯỚC BẠ</b>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="4" style="text-align:center;">
						<i>(Áp dụng đối với tàu thuyền đánh cá, tàu thuyền vận tải thủy nội địa, tàu biển và tài sản khác trừ nhà, đất)</i>
					</td>
				</tr>
				<tr>
					<td class="align-c" style="text-align:center;" colspan="4">
						<b>[01] Kỳ tính thuế: </b>[X] Theo từng lần phát sinh <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="4" style="text-align:center;">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b>
							Lần đầu: [X]  
							<b>[03] </b>
							Bổ sung lần thứ: [ ]
						</xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b>
							Lần đầu: [ ]
							<b>[03] </b>
							Bổ sung lần thứ: [
							<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>
							]
						</xsl:if>
						<br/>
						<xsl:if test="$tkchinh/khaiThay='X'">
						
							<input type="checkbox" id="khaiThay" value="" class="cbt-ct12" checked="checked" disabled="disabled"/>
								</xsl:if>
								<xsl:if test="$tkchinh/khaiThay=''">
													<input type="checkbox" id="khaiThay" value="" class="cbt-ct12" disabled="disabled"/>
												</xsl:if>
							<label> Tổ chức, cá nhân được ủy quyền khai thay cho người nộp thuế
							</label>  
					</td>
				</tr>
					
				
				<!-- <tr>
					<td class="align-l" colspan="4"><b>A. PHẦN NGƯỜI NỘP THUẾ TỰ KÊ KHAI:</b></td>
				</tr> -->					
				<tr>
					<td class="align-l" style="width:280px">
						<b>[04] Tên người nộp thuế (Chủ sở hữu, sử dụng tài sản):</b>
					</td>
					<td colspan="3" class="align-l">
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<!-- <tr>
				<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;"> 
                       <xsl:if test="$tkchinh/khaiThay='X'">
						
							<input type="checkbox" id="khaiThay" value="" class="cbt-ct12"
								checked="checked" disabled="disabled" />
								</xsl:if>
								<xsl:if test="$tkchinh/khaiThay='X'">
													<input type="checkbox" id="khaiThay" value="" class="cbt-ct12"
								 disabled="disabled" />
												</xsl:if>
							<label>&#160;Tổ chức, cá nhân được ủy quyền khai thay cho người nộp thuế
							</label>&#160;&#160;	
				</div>
				</tr> -->
				<tr>
					<td>[05] Ngày, tháng, năm sinh (Đối với người nộp thuế là cá nhân, đại diện hộ gia đình):</td>
					<td class="align-l" colspan="1">
						<xsl:value-of select="$tkchinh/ngaySinh"/>
					</td>
				</tr>
				<tr>
					<td>
						[06] Mã số thuế (nếu có):
					</td>
					<td class="align-l">
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>[07] Số định danh cá nhân/ Số hộ chiếu:</td>
					<td colspan="3" align="align-l" style="width:150px">
						<xsl:value-of select="$ttkthue/NNT/soCMND"/>
					</td>
				</tr>	
				<tr>
					<td>[08] Ngày cấp:</td>
					<td align="align-l" style="width:150px"> 
					<xsl:value-of select="substring($ttkthue/NNT/ngayCap,9,2)"/>/<xsl:value-of select="substring($ttkthue/NNT/ngayCap,6,2)"/>/<xsl:value-of select="substring($ttkthue/NNT/ngayCap,0,5)"/></td>
					<td>[09] Nơi cấp:</td>
					<td align="align-l" style="width:150px"> <xsl:value-of select="$ttkthue/NNT/noiCapCMND"/></td>
				</tr>	
				<tr>
					<td>[10] Địa chỉ:</td>
					<td colspan="3" align="align-l" style="width:150px"> <xsl:value-of select="$ttkthue/NNT/dchiNNT"/></td>
				</tr>			
				<tr>
					<td>[11] Xã/phường/đặc khu</td>
					<td align="align-l" style="width:200px">
						<xsl:value-of select="$ttkthue/NNT/tenPhuongXa"/>
					</td>		
					<td>[12] Tỉnh/thành phố:</td>
					<td align="align-l">
						<xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>												
				</tr>				
				<tr>
					<td>[13] Điện thoại:</td>
					<td align="align-l">
						<xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>					
					<td>[14] Fax:</td>
					<td align="align-l">
						<xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
				</tr>
				<tr>
					<td>[15] Email:</td>
					<td align="align-l">
						<xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>				
				<tr>
					<td><b>[16] Tên tổ chức, cá nhân được ủy quyền khai thay (nếu có):</b></td>
					<td colspan="3" class="align-l"><xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/></td>
				</tr>	
				<tr>
					<td>[17] Mã số thuế:</td>
					<td class="align-l"><xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></td>
				</tr>
				<tr>
					<td>[18] Địa chỉ:</td>
					<td colspan="3" align="align-l">
						<xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
					</td>
				</tr>					
				<tr>
					<td>[19] Xã/phường/đặc khu:</td>
					<td align="align-l">
						<xsl:value-of select="$ttkthue/DLyThue/tenXaDLyThue"/>
					</td>	
					<td>[20] Tỉnh/thành phố:</td>
					<td align="align-l">
						<xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
					</td>									
				</tr>				
				<tr>
					<td>[21] Điện thoại:</td>
					<td align="align-l">
						<xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
					</td>				
					<td>[22] Fax:</td>
					<td align="align-l">
						<xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
					</td>
				</tr>	
				<tr>
					<td>[23] Email:</td>
					<td align="align-l">
						<xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
					</td>
				</tr>					
				<tr>
					<td><b>[24] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có):</b></td>
					<td colspan="3" class="align-l"><xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/></td>
				</tr>	
				<tr>
					<td>[25] Mã số thuế:</td>
					<td class="align-l"><xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></td>
				</tr>
				<tr>
					<td>[26] Hợp đồng dịch vụ làm thủ tục về thuế, số:</td>
					<td align="align-l">
						<xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
					</td>
					<td>ngày</td>
					<td align="align-l" id="ngayKyHDDLyThue"/>
				</tr>
				<tr>
					<td class="align-l" colspan="4"><b>I. TÀI SẢN:</b></td>
				</tr>
				<tr>
					<td>1. Loại tài sản:</td>
					<td class="align-l" colspan="3"><xsl:value-of select="$dacdiemtsan/ctI1_ten"/></td>	
				</tr>	
				<tr>
					<td> Số Giấy chứng nhận do cơ quan đăng kiểm Việt Nam cấp (Đối với hồ sơ khai điện tử):</td>
					<td class="align-l" colspan="3"><xsl:value-of select="$dacdiemtsan/soGCN"/></td>	
				</tr>			
				<tr>
					<td>2. Nhãn hiệu:</td>
					<td class="align-l"><xsl:value-of select="$dacdiemtsan/ctI2_ten"/></td>		
				</tr>
				<tr>
					<td>3. Kiểu loại xe [Số loại hoặc tên thương mại hoặc mã kiểu loại (nếu không có Tên thương
mại); tên thương mại và mã kiểu loại (nếu có) đối với ô tô]:</td>
					<td class="align-l"><xsl:value-of select="$dacdiemtsan/ctI3_ten"/></td>					
				</tr>
				<tr>
					<td>4. Nước sản xuất:</td>
					<td class="align-l"><xsl:value-of select="$dacdiemtsan/ctI4_ten"/></td>		
					<td>5. Năm sản xuất:</td>
					<td class="align-l"><xsl:value-of select="$dacdiemtsan/ctI5"/></td>				
				</tr>		
				<tr>
					<td>6. Thể tích làm việc/Công suất:</td>
					<td class="align-l"><xsl:value-of select="$dacdiemtsan/ctI6_ten"/></td>	
					<td>7. Trọng tải:</td>
					<td class="align-l"><xsl:value-of select="$dacdiemtsan/ctI7_ten"/></td>			
				</tr>			
				<tr>
					<td>8. Số người cho phép chở (kể cả lái xe):</td>
					<td class="align-l" colspan="3"><xsl:value-of select="$dacdiemtsan/ctI8_ten"/></td>		
				</tr>										
				<tr>					
					<td>9. Chất lượng tài sản:</td>
					<td class="align-l" colspan="3" id="CLuongTSan"><xsl:value-of select="$dacdiemtsan/ctI10"/></td>						
				</tr>				
				<tr>
					<td>10. Số máy:</td>
					<td class="align-l"><xsl:value-of select="$dacdiemtsan/ctI11"/></td>	
					<td>11. Số khung:</td>
					<td class="align-l"><xsl:value-of select="$dacdiemtsan/ctI12"/></td>			
				</tr>	
				<tr>
					<td>12. Biển kiểm soát:</td>
					<td class="align-l"><xsl:value-of select="$dacdiemtsan/ctI13"/></td>	
					<td>13. Số đăng ký:</td>
					<td class="align-l"><xsl:value-of select="$dacdiemtsan/ctI14"/></td>			
				</tr>	
				<tr>
					<td>14. Trị giá tài sản (đồng):</td>
					<td class="align-l" colspan="3"><xsl:value-of select="ihtkk:formatNumber($dacdiemtsan/ctI15)"/></td>		
				</tr>					
				<tr>					
					<i><td colspan="4" id="textGTriTSan">(Viết bằng chữ: <xsl:value-of select="$dacdiemtsan/vietBangChu"/>)</td></i>	
					<input type="hidden" id="tongTSanBangChu" name="tongTSanBangChu"/>					
				</tr>

				<tr>
					<td>15. Mẫu số hóa đơn:</td>
					<td class="align-l" colspan="3"><xsl:value-of select="$dacdiemtsan/ctI16"/></td>
				</tr>

				<tr>
					<td>16. Ký hiệu hóa đơn:</td>
					<td class="align-l" colspan="3"><xsl:value-of select="$dacdiemtsan/ctI17"/></td>
				</tr>

				<tr>
					<td>17. Số hóa đơn:</td>
					<td class="align-l" colspan="3"><xsl:value-of select="$dacdiemtsan/ctI18"/></td>
				</tr>

				<tr>
					<td>18. Ngày hóa đơn:</td>
					<td class="align-l" colspan="3">
						<xsl:value-of select="substring($dacdiemtsan/ctI19,9,2)"/>/<xsl:value-of select="substring($dacdiemtsan/ctI19,6,2)"/>/<xsl:value-of select="substring($dacdiemtsan/ctI19,0,5)"/>
					</td>
				</tr>

				<tr>
					<td class="align-l" colspan="4"><b>II. NGUỒN GỐC TÀI SẢN:</b></td>
				</tr>
				<tr>
					<td class="align-l" colspan="4">1. Tổ chức, cá nhân chuyển nhượng tài sản:</td>
				</tr>				
				<tr>					
					<td class="align-l" colspan="4">- Tên tổ chức/cá nhân chuyển nhượng tài sản:  <xsl:value-of select="$nguongoctsan/ct1_tccn"/></td>						
				</tr>	
				<tr>					
					<td class="align-l" colspan="4">- Mã số thuế:  <xsl:value-of select="$nguongoctsan/mst"/></td>						
				</tr>
				<tr>
					<td class="align-l" colspan="4">- Số định danh cá nhân/Hộ chiếu (trường hợp chưa có mã số thuế):</td>
				</tr>
				<tr>					
					<td class="align-l" colspan="4">2. Địa chỉ:  <xsl:value-of select="$nguongoctsan/ct2_dc"/></td>						
				</tr>
				<tr>					
					<td class="align-l" colspan="4">3. Thời điểm làm giấy tờ chuyển nhượng tài sản:  <xsl:value-of select="$nguongoctsan/ct3_td"/></td>							
				</tr>
				<tr>
					<td class="align-l" colspan="4"><b>III. TÀI SẢN THUỘC DIỆN ĐƯỢC MIỄN LỆ PHÍ TRƯỚC BẠ</b> (lý do:</td>
				</tr>
				<tr>
					<td class="align-l" colspan="4" id="txtLydo"><xsl:value-of select="$lydoknop/ctIII_lydo"/></td>
				</tr>
			</table>
		</div>
		</div>
		</div>
		</div>
		</div>
		<xsl:call-template name="tkhaiFooter_02LPTB_TT89"/>
	</xsl:template>
</xsl:stylesheet>