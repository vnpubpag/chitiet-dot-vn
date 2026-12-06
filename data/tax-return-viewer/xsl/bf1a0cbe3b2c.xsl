<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_DS_TNCN_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<!--<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template> 
				
			</table> -->
			<table class="ttinnnt_table" width="100%">
				<br/>
				<tr>
					<td class="align-c">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập - Tự do - Hạnh phúc</b>
						<br/>-------------------
						<br/>
															
					</td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">
                            <xsl:value-of select="$moTaBieuMau"/>
                            </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c"><b>BẢNG KÊ CHI TIẾT SỐ TIỀN NỘP THUẾ CỦA TỔ CHỨC QUẢN LÝ NỀN TẢNG THƯƠNG MẠI ĐIỆN TỬ</b>
					</td>
				</tr>
					<td class="align-c"><i> (Kèm theo chứng từ nộp NSNN:<br/> Số: </i> <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/soChungTu"/>, 
						<i>số tham chiếu: </i><xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/soThamChieu"/>,
						<i>ngày </i> <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ngay,'dd/mm/yyyy')"/> <i>) </i> 
					</td>
				<tr>
					<td class="align-c"><b>[01] </b>Ngày lập: <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd/mm/yyyy')"/>
					</td>
				</tr>
				<tr>
					<td class="align-c"><b>[02] </b>Lần gửi thứ:<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[03] Tên của tổ chức quản lý nền tảng thương mại điện tử: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[04] Mã số thuế khấu trừ, nộp thay: </b>
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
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
	<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="tkhaiHeader_DS_TNCN_TT89">
			<xsl:with-param name="mauTKhai" select="'01/BKNT-TMĐT'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			</xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<table>
					<tr>
						<td colspan="3">
							<b>[05]</b> Số tờ khai/Số quyết định/Số thông báo/Mã định danh hồ sơ (ID): <xsl:value-of select="$tkchinh/Header/ct5"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[06]</b> Kỳ thuế/Ngày quyết định/Ngày thông báo: 
							<xsl:if test="$tkchinh/Header/ct6_kyThue/KyKeKhai != ''"> <xsl:value-of select="$tkchinh/Header/ct6_kyThue/KyKeKhai"/> </xsl:if>
							<xsl:if test="$tkchinh/Header/ct6_ngayQD != ''"> <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct6_ngayQD,'dd/mm/yyyy')"/> </xsl:if>
							<xsl:if test="$tkchinh/Header/ct6_kyThue/ct6_ngayTB != ''"> <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct6_ngayTB,'dd/mm/yyyy')"/></xsl:if>
						</td>
					</tr>
					<xsl:if test="$ttkthue/DLyThue">
						<tr>
							<td class="align-l">
								<b>[07]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): 
								<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
							</td>
						</tr>
						<tr>
							<td class="align-l">
								<b>[08]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
							</td>
						</tr>
						<tr>
							<td colspan="2">
								<b>[09]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
							</td>
							<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="not($ttkthue/DLyThue)">
						<tr>
							<td class="align-l">
								<b>[07]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có):
							</td>
						</tr>
						<tr>
							<td class="align-l"><b>[08]</b> Mã số thuế: </td>
						</tr>
						<tr>
							<td colspan="2">
								<b>[09]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số  
							</td>
							<td> Ngày:</td>
						</tr>
					</xsl:if>
				</table>
				<br/>
				<div class="align-l"><b>I. BẢNG KÊ CHI TIẾT SỐ TIỀN NỘP THUẾ KHẤU TRỪ CỦA TỔ CHỨC NƯỚC NGOÀI</b></div>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>	
					<table class="tkhai_table">
							  <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c "><b>Mã số thuế Tổ chức nước ngoài (nếu có)</b></td>
							<td class="align-c"><b>Tên Tổ chức nước ngoài</b></td>
							<td class="align-c"><b>Nội dung các khoản nộp NSNN (Tiểu mục)</b></td>
							<td class="align-c"><b>Số tiền nộp NSNN</b></td>
						</tr>
						
						<tr>
								<td class="align-c">(01)<br/></td>
								<td class="align-c">(02)<br/></td>
								<td class="align-c">(03)<br/></td>
								<td class="align-c">(04)<br/></td>
								<td class="align-c">(05)<br/></td>
								
						</tr>
							<tr>
								<td class="align-c"><b>I</b></td>
								<td colspan="7"><b>Tiểu mục 1749 – Thuế GTGT</b></td>
							</tr>
						<xsl:for-each select="$tkchinh/ToChucNuocNgoai/NoiDungDSI/TieuMuc1749/CTietTieuMuc1749">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_MST"/></td>
								<td class="align-l"><xsl:value-of select="ct3_tenNNT"/></td>
								<td class="align-l"><xsl:value-of select="ct4_noiDungKhoanNop"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5_soTienNopNSNN)"/></td>
							
							</tr>
						</xsl:for-each>
	         		
						<tr>
							<td class="align-c"><b>II</b></td>
							<td colspan="7"><b>Tiểu mục 1099 – Thuế TNCN</b></td>
						</tr>
						<xsl:for-each select="$tkchinh/ToChucNuocNgoai/NoiDungDSI/TieuMuc1099/CTietTieuMuc1099">
								<xsl:variable name="currentRows" select="position()"/>
							<tr>
									<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_MST"/></td>
								<td class="align-l"><xsl:value-of select="ct3_tenNNT"/></td>
								<td class="align-l"><xsl:value-of select="ct4_noiDungKhoanNop"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5_soTienNopNSNN)"/></td>
							
	         				</tr>	
						</xsl:for-each>	
						<tr>
							<td class="align-c" colspan="4"><b>Tổng cộng tiểu mục 1749</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ToChucNuocNgoai/tongCot5_TM1749)"/></b></td>
						</tr>
						<tr>
							<td class="align-c" colspan="4"><b>Tổng cộng tiểu mục 1099</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ToChucNuocNgoai/tongCot5_TM1099)"/></b></td>
						</tr>
						<tr>
							<td class="align-c" colspan="4"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ToChucNuocNgoai/tongCot5)"/></b></td>
						</tr>
					</table>
					<br/>
				<div class="align-l"><b>II. BẢNG KÊ CHI TIẾT SỐ TIỀN NỘP THUẾ KHẤU TRỪ CỦA HỘ, CÁ NHÂN KINH DOANH</b></div>
				
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>	
					<table class="tkhai_table">
							  <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c "><b>Mã số thuế/Số định danh cá nhân (Số CCCD)/ Số hộ chiếu/ Số giấy tờ định danh của hộ, cá nhân </b></td>
							<td class="align-c"><b>Tên hộ/ Họ và tên cá nhân </b></td>
							<td class="align-c"><b>Nội dung các khoản nộp NSNN (Tiểu mục)</b></td>
							<td class="align-c"><b>Số tiền nộp NSNN</b></td>
						</tr>
						
						<tr>
								<td class="align-c">(01)<br/></td>
								<td class="align-c">(02)<br/></td>
								<td class="align-c">(03)<br/></td>
								<td class="align-c">(04)<br/></td>
								<td class="align-c">(05)<br/></td>
								
						</tr>
							<tr>
								<td class="align-c"><b>I</b></td>
								<td colspan="7"><b>Tiểu mục 1701 – Thuế GTGT</b></td>
							</tr>
						<xsl:for-each select="$tkchinh/HoKinhDoanh/NoiDungDSII/TieuMuc1701/CTietTieuMuc1701">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_MST"/></td>
								<td class="align-l"><xsl:value-of select="ct3_tenNNT"/></td>
								<td class="align-l"><xsl:value-of select="ct4_noiDungKhoanNop"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5_soTienNopNSNN)"/></td>
							
							</tr>
						</xsl:for-each>
	         		
						<tr>
							<td class="align-c"><b>II</b></td>
							<td colspan="7"><b>Tiểu mục 1003 – Thuế TNCN</b></td>
						</tr>
						<xsl:for-each select="$tkchinh/HoKinhDoanh/NoiDungDSII/TieuMuc1003/CTietTieuMuc1003">
								<xsl:variable name="currentRows" select="position()"/>
							<tr>
									<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_MST"/></td>
								<td class="align-l"><xsl:value-of select="ct3_tenNNT"/></td>
								<td class="align-l"><xsl:value-of select="ct4_noiDungKhoanNop"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5_soTienNopNSNN)"/></td>
							
	         				</tr>	
						</xsl:for-each>	
						<tr>
							<td class="align-c" colspan="4"><b>Tổng cộng tiểu mục 1701</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/HoKinhDoanh/tongCot5_TM1701)"/></b></td>
						</tr>
						<tr>
							<td class="align-c" colspan="4"><b>Tổng cộng tiểu mục 1003</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/HoKinhDoanh/tongCot5_TM1003)"/></b></td>
						</tr>
						<tr>
							<td class="align-c" colspan="4"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/HoKinhDoanh/tongCot5)"/></b></td>
						</tr>
					</table>
			</div>
				
		</div>
		<br/>
		
		<xsl:call-template name="tkhaiFooter_TT89"/>
		<div><b><i>Ghi chú:</i></b></div>
		<div>1. Mỗi chứng từ nộp NSNN người nộp thuế lập một Bảng kê chi tiết tương ứng.</div>
		<div>2. Tổng số tiền đã nộp NSNN trên cột (5) trên Bảng kê này phải bằng tổng tiền tổ chức quản lý nền tảng thương mại điện tử đã nộp trên chứng từ nộp NSNN.</div>
		<br/>
		<div><b>Mục I</b></div>
		<div>- Tên nền tảng thương mại điện tử (cột 02): Ghi đầy đủ tên tổ chức quản lý nền tảng thương mại điện tử.</div>
		<div>- Nhóm ngành nghề (cột 07): (01) Hàng hóa; (02) Dịch vụ: (03) Dịch vụ có gắn với hàng hóa; (04) Không xác định được hàng hóa hoặc dịch vụ hoặc loại dịch vụ. Trường hợp một gian hàng kinh doanh hàng hóa, dịch vụ thuộc các nhóm ngành nghề khác nhau thì mỗi ngành nghề kê khai một dòng.</div>
		<di>- Doanh thu của Nhà cung cấp nước ngoài (cột 08): Kê khai doanh thu phát sinh trong tháng theo từng nhóm ngành nghề (sau khi đã trừ đi doanh thu của giao dịch bị hủy hoặc trả lại hàng).</di>
		<di>- Số thuế GTGT (cột 09): Kê khai số thuế GTGT đã khấu trừ phát sinh trong tháng theo từng nhóm ngành nghề (sau khi đã trừ đi thuế GTGT đã khấu trừ của giao dịch bị hủy hoặc trả lại hàng).</di>
		<di>- Số thuế TNDN (cột 10): Kê khai số thuế TNDN đã khấu trừ phát sinh trong tháng theo từng nhóm ngành nghề (sau khi đã trừ đi thuế TNDN đã khấu trừ của giao dịch bị hủy hoặc trả lại hàng).</di>
		<div><b>Mục II</b></div>
		<di>- Tên nền tảng thương mại điện tử (cột 02): Ghi đầy đủ tên tổ chức quản lý nền tảng thương mại điện tử.</di>
		<di>- Cá nhân không cư trú (cột 07): Tích vào ô này nếu kê khai khấu trừ thuế của cá nhân không cư trú</di>
		<di>- Nhóm ngành nghề (cột 08): (01) Hàng hóa; (02) Dịch vụ: (03) Sản xuất, vận tải, dịch vụ có gắn với hàng hóa; (04) Không xác định được hàng hóa hoặc dịch vụ hoặc loại dịch vụ. Trường hợp một gian hàng kinh doanh hàng hóa, dịch vụ thuộc các nhóm ngành nghề khác nhau thì mỗi ngành nghề kê khai một dòng.</di>
		<di>- Doanh thu của hộ, cá nhân (cột 09): Kê khai doanh thu phát sinh trong tháng theo từng nhóm ngành nghề (sau khi đã trừ đi doanh thu của giao dịch bị hủy hoặc trả lại hàng).</di>
		<div>- Số thuế GTGT (cột 10): Kê khai số thuế GTGT đã khấu trừ phát sinh trong tháng theo từng nhóm ngành nghề (sau khi đã trừ đi thuế GTGT đã khấu trừ của giao dịch bị hủy hoặc trả lại hàng).</div>
		<div>- Số thuế TNCN (cột 11): Kê khai số thuế TNCN đã khấu trừ phát sinh trong tháng theo từng nhóm ngành nghề (sau khi đã trừ đi thuế TNCN đã khấu trừ của giao dịch bị hủy hoặc trả lại hàng).</div>	

		
			
			<table style="page-break-inside: avoid;">
				<tr>
					<td>
						<div id="sigDiv"/>
					</td>
				</tr>
			</table>
	</xsl:template>		
</xsl:stylesheet>