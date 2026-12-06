<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeader">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="KY_HIEU_HS"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="motaTBao_1"/>
	<xsl:param name="motaTBao_2"/>
	<xsl:param name="coquanthuecaptren"/>
	<xsl:param name="coquanthue"/>
	<xsl:param name="kieuTBao"/>
	<xsl:param name="diaDanh"/>
	<xsl:param name="CQT_LINE1"/>
	<xsl:param name="CQT_LINE2"/>
	<xsl:param name="CQT_LINE3"/>
	<br/>
	<!--<div class="box_chuyen_doi" >Văn bản chuyển đổi từ <br/>Văn bản điện tử</div>-->
	<br/>
	
						<br/>
						<div style="margin-left:30px;">
						<table cellpadding="0" cellspacing="0" width="100%">
						
						<tr>
						<td width="10%" style="text-align:center;margin-left:100px;  border: 1px solid #000;">Không ghi vào khu vực này</td>
						<td width="60%" style="text-align:center; ">
					<div align="left" style="margin-left:50px; padding:0;">
						<span style="text-transform:uppercase;font-size:12px;"><xsl:value-of select="$coquanthuecaptren"/></span> <br/>
						<span style="font-weight:bold;text-transform:uppercase;font-size:12px;">
                                <xsl:if test="$CQT_LINE1 !=''">
                                                  <xsl:value-of select="$CQT_LINE1"/>
                                 </xsl:if>
                                 <xsl:if test="$CQT_LINE2 !=''">
                                                   <br/> <xsl:value-of select="$CQT_LINE2"/>
                                 </xsl:if>
                                 <xsl:if test="$CQT_LINE3 !=''">
                                                    <br/><xsl:value-of select="$CQT_LINE3"/>
                                 </xsl:if>
                                <!--<xsl:apply-templates select="$TTinChung/CQT/coQuanCapDuoi"/>--> 
						</span>
					</div>
				</td>
						<td style="float:left;font-size:13px; margin-top:14px;" align="center">
							Mẫu số: <span style="font-weight:bold;"><xsl:value-of select="$mauTBao"/></span>
							<br/>
							<span>
							(Theo TT số 19/2020/TT-BTC ngày 31/3/2020 của Bộ trưởng Bộ Tài Chính)<br/>
							Số: <xsl:value-of select="$soTBao"/>/LH-<xsl:value-of select="$KY_HIEU_HS"/></span>
						
						</td>
						</tr>
						</table>
						</div>
						<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			
			<tr>
				<td colspan="2" align="center">
				<br/>
					<p style="font-weight:bold;font-size:14px;"><xsl:value-of select="$kieuTBao"/></p>
					<div style="font-weight:bold;">
					<xsl:value-of select="$motaTBao"/>
					</div>
				</td>
			</tr>
		</tbody>
	</table>
	
</xsl:template>
	
	<xsl:template match="/">
		<xsl:for-each select="TBaoThueDTu">
			<xsl:variable name="tbThue" select="./TBaoThue"/>
			<xsl:variable name="TTinChung" select="$tbThue/TTinChung"/>
			<xsl:variable name="NDungTBao" select="$tbThue/NDungTBao"/>
			<xsl:variable name="ttinVBanCDoi" select="./TTinVBanCDoi"/>
			<xsl:if test="$NDungTBao/HDR/LOAI_LENH_HOAN ='1'">
				<xsl:call-template name="tbaoHeader">
					<xsl:with-param name="mauTBao" select="'C1-04/NS'"/>
					<xsl:with-param name="soTBao" select="$TTinChung/TTinTBaoThue/soTBao"/>
					<xsl:with-param name="KY_HIEU_HS" select="$TTinChung/CQT/KY_HIEU_HS"/>
					<xsl:with-param name="ngayTBao" select="$NDungTBao/HDR/NGAY_LENH_HOAN"/>
					<xsl:with-param name="kieuTBao" select="''"/>
					<xsl:with-param name="motaTBao" select="'LỆNH HOÀN TRẢ KHOẢN THU NGÂN SÁCH NHÀ NƯỚC'"/>
					<xsl:with-param name="motaTBao_1" select="''"/>
					<xsl:with-param name="motaTBao_2" select="''"/>
					<xsl:with-param name="coquanthuecaptren" select="$TTinChung/CQT/coQuanCapTren"/>
					<xsl:with-param name="coquanthue" select="$TTinChung/CQT/tenCQT"/>
					<xsl:with-param name="diaDanh" select="''"/>
					<xsl:with-param name="CQT_LINE1" select="$TTinChung/CQT/CQT_LINE1"/>
					<xsl:with-param name="CQT_LINE2" select="$TTinChung/CQT/CQT_LINE2"/>
					<xsl:with-param name="CQT_LINE3" select="$TTinChung/CQT/CQT_LINE3"/>
				</xsl:call-template>
				<div class="content_kdt" style="line-height: 15pt;">
					<br/>
					Căn cứ Quyết định về việc hoàn thuế số:
					<span>
						<xsl:if test="$NDungTBao/HDR/SO_QD_HOAN !=''">
							<xsl:value-of select="$NDungTBao/HDR/SO_QD_HOAN"/>
						</xsl:if>
					</span>
					 
					<span>ngày:
						<xsl:if test="$NDungTBao/HDR/NGAY_QD_HOAN !=''">
							<xsl:value-of select="ihtkk:stringDatetime($NDungTBao/HDR/NGAY_QD_HOAN,'dd/mm/yyyy')"/>
						</xsl:if>
					</span>
					của cơ quan quản lý thu
					<span>
						<xsl:if test="$NDungTBao/HDR/TEN_CQ_QD_HOAN !=''">
							<xsl:value-of select="$NDungTBao/HDR/TEN_CQ_QD_HOAN"/>
						</xsl:if>
					</span>
					       Mã CQ thu:
					<span>
						<xsl:if test="$NDungTBao/HDR/CQ_QD_HOAN !=''">
							<xsl:value-of select="$NDungTBao/HDR/CQ_QD_HOAN"/>
						</xsl:if>
					</span>
					<br/>
					Đề nghị KBNN A (Nơi trực tiếp hoàn trả):
					<span>
						<xsl:if test="$NDungTBao/HDR/TEN_KBNN !=''">
							<xsl:value-of select="$NDungTBao/HDR/TEN_KBNN"/>
						</xsl:if>
					</span>
					       Tỉnh/TP:
					<span>
						<xsl:if test="$NDungTBao/TINH_KBNN !=''">
							<xsl:value-of select="$NDungTBao/TINH_KBNN"/>
						</xsl:if>
					</span>
					<br/>
					Hoàn trả cho:
					<xsl:if test="$NDungTBao/lyDoHoan ='020201'">
						<span>
							<xsl:if test="$NDungTBao/HDR/TEN !=''">
								Ông/bà <xsl:value-of select="$NDungTBao/HDR/TEN"/>
							</xsl:if>
						</span>
					</xsl:if>
					<xsl:if test="$NDungTBao/lyDoHoan !='020201'">
						<xsl:choose>
							<xsl:when test="$TTinChung/CQT/DVu/pbanDVu = '0300' or $TTinChung/CQT/DVu/pbanDVu = '0310' or $TTinChung/CQT/DVu/pbanDVu = '0900' ">
								 <span>
									<xsl:if test="$NDungTBao/HDR/TEN !=''">
										Ông/bà <xsl:value-of select="$NDungTBao/HDR/TEN"/>
									</xsl:if>
								</span>
							</xsl:when>
							<xsl:otherwise>
								<span>
									<xsl:if test="$NDungTBao/HDR/TEN !=''">
										<xsl:value-of select="$NDungTBao/HDR/TEN"/>
									</xsl:if>
							</span>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:if>
					       Mã số thuế:
					<span>
						<xsl:if test="$NDungTBao/HDR/MST !=''">
							<xsl:value-of select="$NDungTBao/HDR/MST"/>
						</xsl:if>
					</span>
					<br/>
					Địa chỉ:
					<span>
						<xsl:if test="$NDungTBao/HDR/DIA_CHI !=''">
							<xsl:value-of select="$NDungTBao/HDR/DIA_CHI"/>
						</xsl:if>
					</span>
					       Quận/Huyện:
					<span>
						<xsl:if test="$NDungTBao/QUAN_HUYEN !=''">
							<xsl:value-of select="$NDungTBao/QUAN_HUYEN"/>
						</xsl:if>
					</span>
					       Tỉnh/TP:
					<span>
						<xsl:if test="$NDungTBao/TINH_TP !=''">
							<xsl:value-of select="$NDungTBao/TINH_TP"/>
						</xsl:if>
					</span>
					<br/>
					Hình thức hoàn trả bằng:
					<span>      Tiền mặt
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='1'">[X]</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='1'">[ ]</xsl:if>
					</span>
					<span>      Chuyển khoản
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='2'">[X]</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='2'">[ ]</xsl:if>
					</span>
					<br/>
					Tên tổ chức/người nhận tiền: <xsl:value-of select="$NDungTBao/HDR/TEN_CHU_TAI_KHOAN"/>
					<br/>
					Chuyển khoản vào tài khoản số:
					<span>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='2'">
							<xsl:if test="$NDungTBao/HDR/STK !=''">
								<xsl:value-of select="$NDungTBao/HDR/STK"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/STK =''">......</xsl:if>
</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='2'">......</xsl:if>
					</span>
					. Tại Ngân hàng (KBNN) (B):
					<span>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='2'">
							<xsl:if test="$NDungTBao/HDR/TEN_NH !=''">
								<xsl:value-of select="$NDungTBao/HDR/TEN_NH"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/MA_NH =''">......</xsl:if>
</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='2'">......</xsl:if>
					</span>
					<br/>
					(hoặc) trả tiền mặt cho:
					<span>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='1'">
							<xsl:if test="$NDungTBao/HDR/TEN_NGUOI_NHAN_TIEN !=''">
								<xsl:value-of select="$NDungTBao/HDR/TEN_NGUOI_NHAN_TIEN"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/TEN_NGUOI_NHAN_TIEN =''">......</xsl:if>
</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='1'">......</xsl:if>
					</span>
					       Số CMND/HC:
					<span>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='1'">
							<xsl:if test="$NDungTBao/HDR/SO_CMND !=''">
								<xsl:value-of select="$NDungTBao/HDR/SO_CMND"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/SO_CMND =''">......</xsl:if>
</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='1'">......</xsl:if>
					</span>
					      Cấp ngày:
					<span>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC = '1'">
							<xsl:if test="$NDungTBao/HDR/NGAY_CAP !=''">
								<xsl:value-of select="$NDungTBao/HDR/NGAY_CAP"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/NGAY_CAP =''">......</xsl:if>
</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='1'">......</xsl:if>
					</span>
					       Nơi cấp:
					<span>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='1'">
							<xsl:if test="$NDungTBao/HDR/NOI_CAP !=''">
								<xsl:value-of select="$NDungTBao/HDR/NOI_CAP"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/NOI_CAP =''">......</xsl:if>
</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='1'">......</xsl:if>
					</span>
					<br/>
					Lý do hoàn trả:
					<span>
						<xsl:if test="$NDungTBao/HDR/LY_DO !=''">
							<xsl:value-of select="$NDungTBao/HDR/LY_DO"/>
						</xsl:if>.
					</span>
					<br/>
					Chi tiết nội dung khoản hoàn trả:
					<br/>
					<br/>
					<table align="center" class="tkhai_table fz14px" margin-left="10px" cellpadding="0" cellspacing="0" border="1px" width="100%">
						<tbody>
							<tr class="align-c" style="height:50px;">
								<td id="td_table" style="width:7%;">
									<b>STT</b>
								</td>
								<td id="td_table" style="width:20%;">
									<b>Nội dung khoản nộp NSNN/Chi hoàn thuế/Trả lãi(nếu có)</b>
								</td>
								<td id="td_table" style=" width:13%;">
									<b>Mã NDKT</b>
								</td>
								<td id="td_table" style="width:5%;">
									<b>Mã chương</b>
								</td>
								<td id="td_table" style="width:5%;">
									<b>Mã ĐBHC</b>
								</td>
								<td id="td_table" style="width:13%;">
									<b>KBNN nơi thu NSNN</b>
								</td>
								<td id="td_table" style="width:7%;">
									<b>Năm NS</b>
								</td>
								<td id="td_table" style="width:15%;">
									<b>Số tiền đã nộp</b>
								</td>
								<td id="td_table" style="width:15%;">
									<b>Số tiền được quyết định hoàn trả</b>
								</td>
							</tr>
							<xsl:for-each select="$NDungTBao/DTL/ROW">
								<tr>
									<td id="td_table" class="align-c">
										<countNo>
											<xsl:value-of select="position()"/>
										</countNo>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="NOI_DUNG !=''">
											<xsl:value-of select="NOI_DUNG"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="NDKT !=''">
											<xsl:value-of select="NDKT"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="CHUONG !=''">
											<xsl:value-of select="CHUONG"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l"/>
									<td id="td_table" class="align-r">
										<xsl:if test="KBNN_THU !=''">
											<xsl:value-of select="KBNN_THU"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="NAM_NS !=''">
											<xsl:value-of select="NAM_NS"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-r">
										<xsl:if test="SO_TIEN_DA_NOP !=''">
											<xsl:value-of select="ihtkk:formatNumber(SO_TIEN_DA_NOP)"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-c">
										<xsl:if test="SO_TIEN !=''">
											<xsl:value-of select="ihtkk:formatNumber(SO_TIEN)"/>
										</xsl:if>
									</td>
								</tr>
							</xsl:for-each>
							<tr style="width:80%;padding-right:30px;">
								<td id="td_table" class="align-r" colspan="8">
									<b>Tổng cộng</b>
								</td>
								<td class="align-c" style="border-width: 0px">
									<xsl:if test="$NDungTBao/HDR/TONG_TIEN_HOAN_CONLAI !=''">
										<xsl:value-of select="ihtkk:formatNumber($NDungTBao/HDR/TONG_TIEN_HOAN_CONLAI)"/>
									</xsl:if>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<i>Tổng số tiền được hoàn trả ghi bằng chữ:
						<xsl:if test="$NDungTBao/HDR/TONG_TIEN_HOAN_CONLAI !=''">
							<xsl:value-of select="ihtkk:DocTienBangChu($NDungTBao/HDR/TONG_TIEN_HOAN_CONLAI)"/>
							đồng
						</xsl:if>
					</i>
					<div align="center">
						<table style="page-break-inside: avoid;width:100%">
							<tr style="border: none; vertical-align: top;">
								<td style="width:40%;text-align:center;">
									<br/>
									<div style="font-weight:bold;">NGƯỜI LẬP</div>
									<br/>
									<br/>
									<br/>
									<br/>
								</td>
								<td style="width:60%;text-align:center;">
									<xsl:if test="$NDungTBao/HDR/NGAY_PHE_DUYET !=''">
										<xsl:value-of select="ihtkk:stringDatetime($NDungTBao/HDR/NGAY_PHE_DUYET,'dmyhhmiss')"/>
									</xsl:if>
									<xsl:if test="$NDungTBao/HDR/NGAY_PHE_DUYET =''">Ngày....tháng....năm....</xsl:if>
									<br/>
									<xsl:if test="$TTinChung/TTinKy/hThucTL !=''">
										<span style="font-weight:bold;text-transform:uppercase;">
											<xsl:value-of select="$TTinChung/TTinKy/hThucTL"/>. <xsl:value-of select="$TTinChung/TTinKy/chucDanhCBTTL"/>
										</span>
										<br/>
									</xsl:if>
									<xsl:if test="$TTinChung/TTinKy/hThucKT !=''">
										<span style="font-weight:bold;text-transform:uppercase;">KT.
											<xsl:value-of select="$TTinChung/TTinKy/chucDanhCBTKT"/>
										</span>
										<br/>
									</xsl:if>
									<xsl:if test="$TTinChung/TTinKy/chucDanhCBTKy !=''">
										<span style="font-weight:bold;text-transform:uppercase;">
											<xsl:value-of select="$TTinChung/TTinKy/chucDanhCBTKy"/>
										</span>
										<br/>
									</xsl:if>
									<br/>
									<br/>
									<br/>
									<br/>
								</td>
							</tr>
							<tr style="vertical-align: bottom; text-align:center;">
								<td>
									<div>
										<xsl:if test="$NDungTBao/HDR/NGUOI_LAP !=''">
											<b>
												<xsl:value-of select="$NDungTBao/HDR/NGUOI_LAP"/>
											</b>
										</xsl:if>
									</div>
								</td>
								<td>
									<div>
										<b>
											<xsl:value-of select="$TTinChung/TTinKy/tenCBTKy"/>
										</b>
									</div>
								</td>
							</tr>
						</table>
					</div>
					
					<br/>
					
					<br/>
					<div><b>PHẦN KBNN HẠCH TOÁN HOÀN TRẢ</b></div>
					<br/>
					<div>					
						<table align="center" class="tkhai_table fz14px" margin-left="10px" cellpadding="0" cellspacing="0" border="1px" width="100%">
							<tbody>
								<tr>
									<td rowspan="5" width="42%"><b>1. Hạch toán phần hoàn trả:</b> <br/>
										Niên độ hạch toán hoàn trả ...................... <br/>
										- Giảm thu NSNN ☐<br/>
										- Chi NSNN ☐ Mã NDKT ..... Mã chương .....<br/>
										Mã ngành KT .....................									
									</td>
									<td rowspan="2" align="center" width="12%"><b>Mã nguồn <br/> NSNN</b></td>
									<td colspan="2" align="center" width="10%"><b>Định khoản</b></td>
									<td rowspan="2" align="center" width="10%"><b>Mã <br/> ĐBHC</b></td>
									<td rowspan="2" align="center"><b>Số tiền</b></td>
								</tr>
								<tr>
									<td align="center" width="10%">Nợ TK</td>
									<td align="center" width="10%">Có TK</td>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td rowspan="3"><b>2. Hạch toán báo Nợ KB hoàn trả (nếu có):</b> <br/>
										KBNN ............................  Mã<br/>
										KBNN:............................
									</td>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
							</tbody>
						</table>								
					</div>
					
					<BR/>
					
					<div align="center">					
						<table align="center" margin-left="10px" cellpadding="0" cellspacing="0" width="100%">
							<tbody>
								<tr>
									<td rowspan="3" align="center" width="25%">
										<b>NGƯỜI NHẬN TIỀN</b> <BR/>
										Ngày ... tháng ... năm ...<BR/>
										(Ký, ghi họ tên)<BR/><BR/><BR/><BR/>
									</td>
									<td colspan="4" align="center">
										<b>KHO BẠC NHÀ NƯỚC<BR/> HOÀN TRẢ (A)</b><BR/>
										Ngày ... tháng ... năm ....
									</td>
									<td colspan="2" align="center">
										<b>NGÂN HÀNG (KHO BẠC NHÀ NƯỚC) B</b><BR/>
										Ngày ... tháng ... năm ....
									</td>
								</tr>	
								<tr>
									<td colspan="6"> </td>
								</tr>							
								<tr>
									<td align="center"><b>THỦ QUỸ</b></td>
									<td align="center"><b>KẾ TOÁN</b></td>
									<td align="center"><b>KẾ TOÁN TRƯỞNG</b></td>
									<td align="center"><b>GIÁM ĐỐC</b></td>
									<td align="center"><b>KẾ TOÁN</b></td>
									<td align="center"><b>KẾ TOÁN TRƯỞNG</b></td>
								</tr>
							</tbody>
						</table>
					</div>
					<BR/><BR/>
					
				</div>
			</xsl:if>
			<xsl:if test="$NDungTBao/HDR/LOAI_LENH_HOAN ='2'">
				<xsl:call-template name="tbaoHeader">
					<xsl:with-param name="mauTBao" select="'C1-05/NS'"/>
					<xsl:with-param name="soTBao" select="$TTinChung/TTinTBaoThue/soTBao"/>
					<xsl:with-param name="KY_HIEU_HS" select="$TTinChung/CQT/KY_HIEU_HS"/>
					<xsl:with-param name="ngayTBao" select="$NDungTBao/HDR/NGAY_LENH_HOAN"/>
					<xsl:with-param name="kieuTBao" select="''"/>
					<xsl:with-param name="motaTBao" select="'LỆNH HOÀN TRẢ KIÊM BÙ TRỪ THU NSNN'"/>
					<xsl:with-param name="motaTBao_1" select="''"/>
					<xsl:with-param name="motaTBao_2" select="''"/>
					<xsl:with-param name="coquanthuecaptren" select="$TTinChung/CQT/coQuanCapTren"/>
					<xsl:with-param name="coquanthue" select="$TTinChung/CQT/tenCQT"/>
					<xsl:with-param name="diaDanh" select="''"/>
					<xsl:with-param name="CQT_LINE1" select="$TTinChung/CQT/CQT_LINE1"/>
					<xsl:with-param name="CQT_LINE2" select="$TTinChung/CQT/CQT_LINE2"/>
					<xsl:with-param name="CQT_LINE3" select="$TTinChung/CQT/CQT_LINE3"/>
				</xsl:call-template>
				<div class="content_kdt" style="line-height: 15pt;">
					<br/>
					Căn cứ Quyết định về việc hoàn thuế kiêm bù trừ ngân sách nhà nước số
					<span>
						<xsl:if test="$NDungTBao/HDR/SO_QD_HOAN !=''">
							<xsl:value-of select="$NDungTBao/HDR/SO_QD_HOAN"/>
						</xsl:if>
					</span>
					  ngày
					<xsl:value-of select="ihtkk:stringDatetime($NDungTBao/HDR/NGAY_QD_HOAN,'dd')"/>
					tháng
					<xsl:value-of select="ihtkk:stringDatetime($NDungTBao/HDR/NGAY_QD_HOAN,'mm')"/>
					năm
					<xsl:value-of select="ihtkk:stringDatetime($NDungTBao/HDR/NGAY_QD_HOAN,'yyyy')"/>
					của cơ quan quản lý thu
					<span>
						<xsl:if test="$NDungTBao/HDR/TEN_CQ_QD_HOAN !=''">
							<xsl:value-of select="$NDungTBao/HDR/TEN_CQ_QD_HOAN"/>
						</xsl:if>
					</span>
					.     Mã CQ thu:
					<span>
						<xsl:if test="$NDungTBao/HDR/CQ_QD_HOAN !=''">
							<xsl:value-of select="$NDungTBao/HDR/CQ_QD_HOAN"/>
						</xsl:if>
					</span>
					<br/>
					Đề nghị KBNN A:
					<span>
						<xsl:if test="$NDungTBao/HDR/TEN_KBNN !=''">
							<xsl:value-of select="$NDungTBao/HDR/TEN_KBNN"/>
						</xsl:if>
					</span>
					. Tỉnh, TP:
					<span>
						<xsl:if test="$NDungTBao/TINH_KBNN !=''">
							<xsl:value-of select="$NDungTBao/TINH_KBNN"/>
						</xsl:if>
					</span>
					<br/>
					<span style="font-weight:bold">1) Hoàn trả cho: </span>
					<xsl:if test="$NDungTBao/lyDoHoan ='020201'">
						<span>
							<xsl:if test="$NDungTBao/HDR/TEN !=''">
								Ông/bà <xsl:value-of select="$NDungTBao/HDR/TEN"/>
							</xsl:if>
						</span>
					</xsl:if>
					<xsl:if test="$NDungTBao/lyDoHoan !='020201'">
						<xsl:choose>
							<xsl:when test="$TTinChung/CQT/DVu/pbanDVu = '0300' or $TTinChung/CQT/DVu/pbanDVu = '0310' or $TTinChung/CQT/DVu/pbanDVu = '0900' ">
								 <span>
									<xsl:if test="$NDungTBao/HDR/TEN !=''">
										Ông/bà <xsl:value-of select="$NDungTBao/HDR/TEN"/>
									</xsl:if>
								</span>
							</xsl:when>
							<xsl:otherwise>
								<span>
									<xsl:if test="$NDungTBao/HDR/TEN !=''">
										<xsl:value-of select="$NDungTBao/HDR/TEN"/>
									</xsl:if>
							</span>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:if>
					.       Mã số thuế:
					<span>
						<xsl:if test="$NDungTBao/HDR/MST !=''">
							<xsl:value-of select="$NDungTBao/HDR/MST"/>
						</xsl:if>
					</span>
					<br/>
					Địa chỉ:
					<span>
						<xsl:if test="$NDungTBao/HDR/DIA_CHI !=''">
							<xsl:value-of select="$NDungTBao/HDR/DIA_CHI"/>
						</xsl:if>
					</span>
					.   Quận/Huyện:
					<span>
						<xsl:if test="$NDungTBao/QUAN_HUYEN !=''">
							<xsl:value-of select="$NDungTBao/QUAN_HUYEN"/>
						</xsl:if>
					</span>
					.   Tỉnh/TP:
					<span>
						<xsl:if test="$NDungTBao/TINH_TP !=''">
							<xsl:value-of select="$NDungTBao/TINH_TP"/>
						</xsl:if>
					</span>
					<br/>
					Lý do hoàn trả:
					<span>
						<xsl:if test="$NDungTBao/HDR/LY_DO !=''">
							<xsl:value-of select="$NDungTBao/HDR/LY_DO"/>
						</xsl:if>.
					</span>
					<br/>
					Chi tiết nội dung khoản hoàn trả:
					<br/>
					<br/>
					<table align="center" class="tkhai_table fz14px" margin-left="10px" cellpadding="0" cellspacing="0" border="1px" width="100%">
						<tbody>
							<tr class="align-c" style="height:50px;">
								<td id="td_table" style="width:7%;">
									<b>STT</b>
								</td>
								<td id="td_table" style="width:20%;">
									<b>Nội dung khoản nộp NSNN/Chi hoàn thuế/Trả lãi (nếu có)</b>
								</td>
								<td id="td_table" style=" width:13%;">
									<b>Mã NDKT</b>
								</td>
								<td id="td_table" style="width:5%;">
									<b>Mã chương</b>
								</td>
								<td id="td_table" style="width:5%;">
									<b>Mã ĐBHC</b>
								</td>
								<td id="td_table" style="width:13%;">
									<b>KBNN nơi thu NSNN</b>
								</td>
								<td id="td_table" style="width:7%;">
									<b>Năm NS</b>
								</td>
								<td id="td_table" style="width:15%;">
									<b>Số tiền đã nộp</b>
								</td>
								<td id="td_table" style="width:15%;">
									<b>Số tiền được quyết định hoàn</b>
								</td>
							</tr>
							<xsl:for-each select="$NDungTBao/DTL/ROW[LOAI_TT ='1' or LOAI_TT='4']">
								<xsl:variable name="pos1" select="position()"/>
								<tr>
									<td id="td_table" class="align-c">
										<countNo>
											<xsl:value-of select="$pos1"/>
										</countNo>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="NOI_DUNG !=''">
											<xsl:value-of select="NOI_DUNG"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="NDKT !=''">
											<xsl:value-of select="NDKT"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="CHUONG !=''">
											<xsl:value-of select="CHUONG"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l"/>
									<td id="td_table" class="align-r">
										<xsl:if test="KBNN_THU !=''">
											<xsl:value-of select="KBNN_THU"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="NAM_NS !=''">
											<xsl:value-of select="NAM_NS"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="SO_TIEN_DA_NOP !=''">
											<xsl:value-of select="ihtkk:formatNumber(SO_TIEN_DA_NOP)"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-c">
										<xsl:if test="SO_TIEN !=''">
											<xsl:value-of select="ihtkk:formatNumber(SO_TIEN)"/>
										</xsl:if>
									</td>
								</tr>
							</xsl:for-each>
							<tr>
								<td id="td_table" class="align-r" colspan="8">
									<b>Tổng cộng</b>
								</td>
								<td id="td_table" class="align-c" style="width:100px;">
									<xsl:if test="$NDungTBao/HDR/TONG_TIEN_DUOC_HOAN !=''">
										<xsl:value-of select="ihtkk:formatNumber($NDungTBao/HDR/TONG_TIEN_DUOC_HOAN)"/>
									</xsl:if>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					Tổng số tiền được hoàn trả ghi bằng chữ:
					<xsl:if test="$NDungTBao/HDR/TONG_TIEN_DUOC_HOAN !=''">
						<xsl:value-of select="ihtkk:DocTienBangChu($NDungTBao/HDR/TONG_TIEN_DUOC_HOAN)"/>
						đồng
					</xsl:if>
					<br/>
					2) Khấu trừ khoản hoàn trả để thu NSNN:
					<br/>
					Chi tiết nội dung khoản thu:
					<br/>
					<table align="center" class="tkhai_table fz14px" cellpadding="0" cellspacing="0" border="1px" width="100%">
						<tbody>
							<tr class="align-c" style="height:50px;">
								<td id="td_table" style="width:7%;">
									<b>STT</b>
								</td>
								<td id="td_table" style="width:20%;">
									<b>Nội dung khoản thu NSNN</b>
								</td>
								<td id="td_table" style=" width:13%;">
									<b>Mã số thuế</b>
								</td>
								<td id="td_table" style="width:10%;">
									<b>Số Tờ khai/Quyết định/Thông báo</b>
								</td>
								<td id="td_table" style="width:13%;">
									<b>Kỳ thuế/Ngày Tờ khai/Quyết định/Thông báo</b>
								</td>
								<td id="td_table" style="width:7%;">
									<b>Mã TKKT</b>
								</td>
								<td id="td_table" style="width:15%;">
									<b>Mã NDKT</b>
								</td>
								<td id="td_table" style="width:15%;">
									<b>Mã CQ thu</b>
								</td>
								<td id="td_table" style="width:5%;">
									<b>Mã chương</b>
								</td>
								<td id="td_table" style="width:5%;">
									<b>Mã ĐBHC</b>
								</td>
								<td id="td_table" style="width:15%;">
									<b>KBNN nơi thu NSNN</b>
								</td>
								<td id="td_table" style="width:50px;">
									<b>Số tiền thu NSNN</b>
								</td>
							</tr>
							<xsl:for-each select="$NDungTBao/DTL/ROW[LOAI_TT ='2']">
								<xsl:variable name="pos2" select="position()"/>
								<tr>
									<td id="td_table" class="align-c">
										<countNo>
											<xsl:value-of select="$pos2"/>
										</countNo>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="NOI_DUNG !=''">
											<xsl:value-of select="NOI_DUNG"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="TIN !=''">
											<xsl:value-of select="TIN"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="SO_TB_TK_QD !=''">
											<xsl:value-of select="SO_TB_TK_QD"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-r">
										<xsl:if test="NGAY_KYTHUE !=''">
											<xsl:value-of select="NGAY_KYTHUE"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="MA_TK !=''">
											<xsl:value-of select="MA_TK"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="NDKT !=''">
											<xsl:value-of select="NDKT"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="MA_CQT !=''">
											<xsl:value-of select="MA_CQT"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="CHUONG !=''">
											<xsl:value-of select="CHUONG"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l"/>
									<td id="td_table" class="align-l">
										<xsl:if test="KBNN_THU !=''">
											<xsl:value-of select="KBNN_THU"/>
										</xsl:if>
									</td>
									<td id="td_table" class="align-l">
										<xsl:if test="SO_TIEN !=''">
											<xsl:value-of select="ihtkk:formatNumber(SO_TIEN)"/>
										</xsl:if>
									</td>
								</tr>
							</xsl:for-each>
							<tr>
								<td id="td_table" class="align-r" colspan="11">
									<b>Tổng cộng</b>
								</td>
								<td id="td_table" class="align-r" width="50px" style="width:50px;">
									<xsl:if test="$NDungTBao/HDR/TONG_TIEN_KHAU_TRU !=''">
										<xsl:value-of select="ihtkk:formatNumber($NDungTBao/HDR/TONG_TIEN_KHAU_TRU)"/>
									</xsl:if>
								</td>
							</tr>
						</tbody>
					</table>
					<BR/>
					Tổng số tiền nộp Ngân sách ghi bằng chữ:
					<xsl:if test="$NDungTBao/HDR/TONG_TIEN_KHAU_TRU !=''">
						<xsl:value-of select="ihtkk:DocTienBangChu($NDungTBao/HDR/TONG_TIEN_KHAU_TRU)"/>
						đồng
					</xsl:if>
					<br/>
					<span style="font-weight:bold;">3. Hoàn trả số tiền còn lại sau khi đã bù trừ khoản phải nộp NSNN:</span>
					Bằng số:
					<xsl:if test="$NDungTBao/HDR/TONG_TIEN_HOAN_CONLAI !=''">
						<xsl:value-of select="ihtkk:formatNumber($NDungTBao/HDR/TONG_TIEN_HOAN_CONLAI)"/>
					</xsl:if>
					<br/>
					<i>Bằng chữ:
						<xsl:if test="$NDungTBao/HDR/TONG_TIEN_HOAN_CONLAI !=''">
							<xsl:value-of select="ihtkk:DocTienBangChu($NDungTBao/HDR/TONG_TIEN_HOAN_CONLAI)"/>
							đồng
						</xsl:if>
					</i>
					<br/>
					Hình thức hoàn trả bằng:
					<span>      Tiền mặt
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='1'">[X]</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='1'">[ ]</xsl:if>
					</span>
					<span>      Chuyển khoản
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='2'">[X]</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='2'">[ ]</xsl:if>
					</span>
					<br/>
					Tên tổ chức/người nhận tiền: <xsl:if test="$NDungTBao/HDR/TEN_CHU_TAI_KHOAN !=''">
								<xsl:value-of select="$NDungTBao/HDR/TEN_CHU_TAI_KHOAN"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/TEN_CHU_TAI_KHOAN =''">......</xsl:if>
					<br/>
					Chuyển tiền vào tài khoản số:
					<span>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='2'">
							<xsl:if test="$NDungTBao/HDR/STK !=''">
								<xsl:value-of select="$NDungTBao/HDR/STK"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/STK =''">......</xsl:if>
</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='2'">......</xsl:if>
					</span>
					. Tại Ngân hàng KBNN (B):
					<span>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='2'">
							<xsl:if test="$NDungTBao/HDR/TEN_NH !=''">
								<xsl:value-of select="$NDungTBao/HDR/TEN_NH"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/TEN_NH =''">......</xsl:if>
</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='2'">......</xsl:if>
					</span>
					<br/>
					(hoặc) trả tiền mặt cho:
					<span>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='1'">
							<xsl:if test="$NDungTBao/HDR/TEN_NGUOI_NHAN_TIEN !=''">
								<xsl:value-of select="$NDungTBao/HDR/TEN_NGUOI_NHAN_TIEN"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/TEN_NGUOI_NHAN_TIEN =''">......</xsl:if>
</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='1'">......</xsl:if>
					</span>
					       Số CMND/HC:
					<span>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='1'">
							<xsl:if test="$NDungTBao/HDR/SO_CMND !=''">
								<xsl:value-of select="$NDungTBao/HDR/SO_CMND"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/SO_CMND =''">......</xsl:if>
</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='1'">......</xsl:if>
					</span>
					       Cấp ngày:
					<span>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='1'">
							<xsl:if test="$NDungTBao/HDR/NGAY_CAP !=''">
								<xsl:value-of select="ihtkk:stringDatetime($NDungTBao/HDR/NGAY_CAP,'dd/mm/yyyy')"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/NGAY_CAP =''">......</xsl:if>
</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='1'">......</xsl:if>
					</span>
					       Nơi cấp:
					<span>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC ='1'">
							<xsl:if test="$NDungTBao/HDR/NOI_CAP !=''">
								<xsl:value-of select="$NDungTBao/HDR/NOI_CAP"/>
							</xsl:if>
							<xsl:if test="$NDungTBao/HDR/NOI_CAP =''">......</xsl:if>
</xsl:if>
						<xsl:if test="$NDungTBao/HDR/HINH_THUC !='1'">......</xsl:if>
					</span>
					.
					<br/>
					<BR/>
					<table style="page-break-inside: avoid;width:100%">
						<tr style="vertical-align: top;">
							<td style="width:45%;text-align:center;">
								<table style="page-break-inside: avoid;width:70%">
									<tr>
										<td class="align-c" colspan="2">
											<span style="font-weight:bold;">NGƯỜI NHẬN TIỀN</span>
											<br/>
											<br/>
											<br/>
											<br/>
											<br/>
											<br/>
											<br/>
											<br/>
											<br/>
										</td>
									</tr>
								</table>
							</td>
							<td>
								<table>
									<tr>
										<td class="align-c" colspan="10" style="font-weight:bold;">
											<xsl:if test="$TTinChung/CQT/tenCQT!=''">
												<xsl:value-of select="$TTinChung/CQT/tenCQT"/>
											</xsl:if>
										</td>
									</tr>
									<tr>
										<td class="align-c" colspan="10">
											<xsl:if test="$NDungTBao/HDR/NGAY_PHE_DUYET !=''">
												<xsl:value-of select="ihtkk:stringDatetime($NDungTBao/HDR/NGAY_PHE_DUYET,'dmyhhmiss')"/>
											</xsl:if>
											<xsl:if test="$NDungTBao/HDR/NGAY_PHE_DUYET =''">Ngày....tháng....năm....</xsl:if>
										</td>
									</tr>
									<tr style="vertical-align: top; ">
										<td style="width:45%;text-align:center; ">
											<div style="font-size:13pt;font-weight:bold;text-transform:uppercase; margin-top: 2mm;">Người lập</div>
											<br/>
											<br/>
											<br/>
										</td>
										<td/>
										<td style="width:55%;text-align:center;">
											<div style="font-size:13pt;font-weight:bold;text-transform:uppercase; margin-top: 2mm;">
												<xsl:if test="$TTinChung/TTinKy/hThucTL !=''">
													<span style="font-weight:bold;text-transform:uppercase;">
														<xsl:value-of select="$TTinChung/TTinKy/hThucTL"/>. <xsl:value-of select="$TTinChung/TTinKy/chucDanhCBTTL"/>
													</span>
													<br/>
												</xsl:if>
												<xsl:if test="$TTinChung/TTinKy/hThucKT !=''">
													<span style="font-weight:bold;text-transform:uppercase;">KT.
														<xsl:value-of select="$TTinChung/TTinKy/chucDanhCBTKT"/>
													</span>
													<br/>
												</xsl:if>
												<xsl:if test="$TTinChung/TTinKy/chucDanhCBTKy !=''">
													<span style="font-weight:bold;text-transform:uppercase;">
														<xsl:value-of select="$TTinChung/TTinKy/chucDanhCBTKy"/>
													</span>
													<br/>
												</xsl:if>
											</div>
											<br/>
											<br/>
											<br/>
											<br/>
										</td>
									</tr>
								</table>
							</td>
						</tr>
						<tr style="vertical-align: top">
							<td>
								<table>
									<tr>
										<td style="width:70%;text-align:center;">
											<b>
												<xsl:if test="$NDungTBao/HDR/TEN !=''">
													<xsl:value-of select="$NDungTBao/HDR/TEN"/>
												</xsl:if>
											</b>										
										</td>
										<td/>
									</tr>
								</table>
							</td>
							<td>
								<table>
									<tr>
										<td style="width:45%;text-align:center;vertical-align: top;height: 35px">
												<b>
													<xsl:if test="$NDungTBao/HDR/NGUOI_LAP !=''">
														<xsl:value-of select="$NDungTBao/HDR/NGUOI_LAP"/>
													</xsl:if>
												</b>									
										</td>
										<td/>
										<td style="width:55%;text-align:center;vertical-align: top; ">
												<b>
													<xsl:value-of select="$TTinChung/TTinKy/tenCBTKy"/>
												</b>
										</td>
									</tr>
								</table>								
							</td>
						</tr>
					</table>
					
					<br/>
						
					<br/>				
					<div>					
						<table align="center" class="tkhai_table fz14px" margin-left="10px" cellpadding="0" cellspacing="0" border="1px" width="100%">
							<tbody>
								<tr>
									<td rowspan="2" align="center" width="50%"><b>PHẦN KBNN HẠCH TOÁN</b></td>
									<td rowspan="2" align="center" width="12%"><b>Mã nguồn <br/> NSNN</b></td>
									<td colspan="2" align="center" width="8%"><b>Định khoản</b></td>
									<td rowspan="2" align="center" width="8%"><b>Mã <br/> ĐBHC</b></td>
									<td rowspan="2" align="center"><b>Số tiền</b></td>
								</tr>
								<tr>
									<td align="center" width="8%">Nợ TK</td>
									<td align="center" width="8%">Có TK</td>
								</tr>
								<tr>
									<td rowspan="5">
										<i><b>1. Hạch toán phần hoàn trả:</b></i><br/>
										- Niên độ hạch toán hoàn trả:<br/>
										- Giảm thu NSNN ☐<br/>
										- Chi NSNN ☐ Mã NDKT ............. Mã chương ............<br/>
										Mã ngành KT: .....................<br/>										
									</td>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td rowspan="4">
										<i><b>2. Hạch toán phần nộp ngân sách:</b></i><br/>
										- Tại KBNN hoàn trả: <br/>
										- Tại KBNN B: ...................... Mã KBNN: <br/>
										........................................<br/>
										- <br/>	
										......................................................................<br/>
										....
									</td>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td rowspan="3">
										<i><b>3. Hạch toán báo Nợ KB hoàn trả (nếu có):</b></i><br/>
										- Tại KBNN: .............. Mã KBNN: ..................<br/>
										- Tại KBNN: .............. Mã KBNN: ..................<br/>
									</td>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td rowspan="3">
										<i><b>4. Hạch toán báo Có KB nơi ghi thu (nếu có):</b></i><br/>
										- Tại KBNN: .............. Mã KBNN: ..................<br/>
										- Tại KBNN: ...............Mã KBNN: ..................<br/>										
									</td>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
								<tr>
									<td>
										<i><b>5. Hạch toán phần còn lại trả cho đối tượng thụ hưởng (số còn lại được hoàn trả sau khi bù trừ):</b></i><br/>
									</td>
									<td> </td>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
							</tbody>
						</table>								
					</div>					
					<BR/>
					
					<div align="center">					
						<table align="center" margin-left="10px" cellpadding="0" cellspacing="0" width="100%">
							<tbody>
								<tr>									
									<td colspan="4" align="center">
										<b>KHO BẠC NHÀ NƯỚC HOÀN TRẢ (A)</b><BR/>
										Ngày ... tháng ... năm ....<BR/>
									</td>
									<td colspan="2" align="center">
										<b>NGÂN HÀNG (KHO BẠC NHÀ NƯỚC) B</b><BR/>
										Ngày ... tháng ... năm ....
									</td>
								</tr>	
								<tr>
									<td colspan="6"> </td>
								</tr>							
								<tr>
									<td align="center"><b>THỦ<br/>QUỸ</b></td>
									<td align="center"><b>KẾ<br/>TOÁN</b></td>
									<td align="center"><b>KẾ TOÁN<br/>TRƯỞNG</b></td>
									<td align="center"><b>GIÁM<br/>ĐỐC</b></td>
									<td align="center"><b>KẾ TOÁN</b></td>
									<td align="center"><b>KẾ TOÁN TRƯỞNG</b></td>
								</tr>
							</tbody>
						</table>
					</div>
					<BR/><BR/>
					
				</div>
			</xsl:if>
			<br/>
			<br/>
			<br/>
			<br/>
		</xsl:for-each>		
	</xsl:template>
</xsl:stylesheet>